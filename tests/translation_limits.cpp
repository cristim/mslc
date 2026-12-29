// Copyright (C) 2026 Lubos Dolezel

#include "mslc/mslc.h"

#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>

namespace {

void check(bool value, const char* message) {
	if (!value) {
		std::fprintf(stderr, "%s\n", message);
		std::exit(1);
	}
}

void refused(const std::string& source, MslcTranslationLimits limits, const char* expected,
	const uint32_t* cancel = nullptr) {
	uint8_t* spirv = reinterpret_cast<uint8_t*>(1);
	size_t size = 1;
	char* reflection = reinterpret_cast<char*>(1);
	char* error = nullptr;
	int status = mslc_translate_with_limits(source.data(), source.size(), nullptr, &limits, cancel,
		&spirv, &size, &reflection, &error);
	check(status == 1, "limited translation did not fail as a compilation");
	check(!spirv && size == 0 && !reflection && error, "limited translation returned a partial result");
	check(std::strstr(error, expected), error);
	mslc_free(error);
}

}

bool compiles(const std::string& source, const MslcTranslationLimits& limits) {
	uint8_t* spirv = nullptr;
	size_t size = 0;
	char* reflection = nullptr;
	char* error = nullptr;
	const int status = mslc_translate_with_limits(source.data(), source.size(), nullptr, &limits, nullptr,
		&spirv, &size, &reflection, &error);
	mslc_free(spirv);
	mslc_free(reflection);
	mslc_free(error);
	return status == 0;
}

// The least instruction budget the source compiles with.
uint64_t instructionsNeeded(const std::string& source) {
	MslcTranslationLimits limits;
	mslc_default_translation_limits(&limits);
	uint64_t low = 0, high = limits.instructions;
	while (low + 1 < high) {
		limits.instructions = low + (high - low) / 2;
		(compiles(source, limits) ? high : low) = limits.instructions;
	}
	return high;
}

// Each entry point has a budget of its own, so many of them pass where one passes.
void budgetIsPerEntryPoint() {
	std::string one, many;
	for (int i = 0; i < 100; ++i) {
		const std::string kernel = "kernel void k" + std::to_string(i)
			+ "(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]]) { out[i] = i * 3 + 1; }\n";
		if (i == 0) one = kernel;
		many += kernel;
	}
	MslcTranslationLimits limits;
	mslc_default_translation_limits(&limits);
	limits.instructions = 2 * instructionsNeeded(one);
	check(compiles(many, limits), "a unit of many entry points ran out of the budget of one");
}

void sourceLibrariesShareInputBudget(const MslcTranslationLimits& defaults, const std::string& mainSource) {
	const std::string library = "//" + std::string(1024 * 1024, ' ');
	const MslcSourceUnit libraryUnit { library.data(), library.size(), nullptr };
	std::vector<MslcSourceUnit> units { { mainSource.data(), mainSource.size(), nullptr } };
	units.insert(units.end(), defaults.totalBytes / library.size() + 1, libraryUnit);
	uint8_t* spirv = reinterpret_cast<uint8_t*>(1);
	size_t size = 1;
	char* reflection = reinterpret_cast<char*>(1);
	char* error = nullptr;
	const int status = mslc_translate_libraries(units.data(), units.size(), &spirv, &size, &reflection, &error);
	check(status == 1, "source libraries did not share the default input budget");
	check(!spirv && size == 0 && !reflection && error, "source library limit returned a partial result");
	check(std::strstr(error, "translation limit exceeded: total bytes at source input"), error);
	mslc_free(error);
}

int main() {
	MslcTranslationLimits defaults;
	mslc_default_translation_limits(&defaults);
	const std::string valid = "kernel void k(device uint* out [[buffer(0)]]) { out[0] = 1; }";
	sourceLibrariesShareInputBudget(defaults, valid);

	auto limits = defaults;
	limits.steps = 8;
	refused("#define X(a) a a\n#define Y(a) X(X(X(a)))\nY(Y(Y(1)))\n" + valid,
		limits, "translation limit exceeded: steps at lexer");

	limits = defaults;
	limits.nestingDepth = 0;
	std::string nested = valid;
	nested.insert(nested.find('1'), 128, '(');
	nested.insert(nested.find(';'), 128, ')');
	refused(nested, limits, "translation limit exceeded: nesting depth at macro expansion");

	limits = defaults;
	limits.types = 0;
	refused(valid, limits, "translation limit exceeded: types at SPIR-V type declaration");

	limits = defaults;
	limits.instructions = 0;
	refused(valid, limits, "translation limit exceeded: instructions at SPIR-V emission");

	limits = defaults;
	limits.totalBytes = valid.size();
	refused(valid, limits, "translation limit exceeded: total bytes at lexer tokens");

	limits = defaults;
	limits.outputBytes = 4;
	refused(valid, limits, "translation limit exceeded: output bytes at SPIR-V output");

	limits = defaults;
	limits.totalBytes = 1024 * 1024;
	refused("constant uint huge[1073741824] = {}; " + valid,
		limits, "translation limit exceeded: total bytes at constant array");

	limits = defaults;
	limits.steps = 10000;
	refused("constexpr uint count() { uint n = 0; for (uint i = 0; i < 1000000000; ++i) ++n; "
		"return n; } constant uint counted = count(); " + valid,
		limits, "translation limit exceeded: steps at constant evaluation");

	limits = defaults;
	limits.nestingDepth = 64;
	refused("template<int N> constexpr uint recurse() { return recurse<N + 1>(); } "
		"constant uint recursed = recurse<0>(); " + valid,
		limits, "translation limit exceeded: nesting depth at constant evaluation");

	// with the defaults, hostile input ends in an error, not in a crash
	std::string deep = valid;
	deep.insert(deep.find('1'), 100000, '(');
	deep.insert(deep.find(';'), 100000, ')');
	check(!compiles(deep, defaults), "100000 nested parentheses compiled");
	std::string braces = "kernel void k() " + std::string(100000, '{') + std::string(100000, '}');
	check(!compiles(braces, defaults), "100000 nested blocks compiled");

	budgetIsPerEntryPoint();

	uint32_t cancelled = 1;
	refused(valid, defaults, "translation cancelled at source input", &cancelled);

	uint8_t* spirv = nullptr;
	size_t size = 0;
	char* reflection = nullptr;
	char* error = nullptr;
	check(mslc_translate(valid.data(), valid.size(), nullptr, &spirv, &size, &reflection, &error) == 0,
		error ? error : "translation after a limit failure did not succeed");
	check(spirv && size && reflection && !error, "successful translation returned incomplete output");
	mslc_free(spirv);
	mslc_free(reflection);

	// a generated program of 50,000 lines needs less than a twentieth of the defaults
	std::string generated = "kernel void generated(device float* out [[buffer(0)]]) {\n\tfloat x = out[0];\n";
	for (int line = 0; line < 49995; ++line) {
		generated += "\tx = x * 1.5f + " + std::to_string(line % 97) + ".0f;\n";
	}
	generated += "\tout[0] = x;\n}\n";
	MslcTranslationLimits twentieth = defaults;
	twentieth.steps /= 20;
	twentieth.types /= 20;
	twentieth.instructions /= 20;
	twentieth.totalBytes /= 20;
	twentieth.outputBytes /= 20;
	check(compiles(generated, twentieth), "the generated 50,000-line shader needs too much of the budget");
	return 0;
}
