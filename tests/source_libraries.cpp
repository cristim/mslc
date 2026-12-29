// Copyright (C) 2026 Lubos Dolezel

#include <mslc/mslc.h>

#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

namespace {

bool compile(const std::vector<const char*>& sources, const std::string& path, std::string& diagnostic) {
	std::vector<MslcSourceUnit> units;
	for (const char* source: sources) units.push_back({ source, std::strlen(source), nullptr });
	uint8_t* spirv = nullptr;
	size_t size = 0;
	char* error = nullptr;
	const int status = mslc_translate_libraries(units.data(), units.size(), &spirv, &size, nullptr, &error);
	diagnostic = error ? error : "";
	mslc_free(error);
	if (status != 0) return false;
	FILE* output = std::fopen(path.c_str(), "wb");
	const bool written = output && std::fwrite(spirv, 1, size, output) == size && std::fclose(output) == 0;
	mslc_free(spirv);
	return written;
}

bool failsWith(const std::vector<const char*>& sources, const char* name) {
	std::string diagnostic;
	if (compile(sources, "/dev/null", diagnostic)) return false;
	return diagnostic.find(name) != std::string::npos;
}

}

int main(int argc, char** argv) {
	if (argc != 2) return 2;
	const std::string directory = argv[1];
	const char* mainSource = "using namespace metal; float choose(float); kernel void source_lookup(device float* out [[buffer(0)]]) { out[0] = choose(10.0f); }";
	const char* first = "using namespace metal; static float local(float x) { return x + 1.0f; } constant float amount = 2.0f; float choose(float x) { return local(x) * amount; }";
	const char* second = "using namespace metal; static float local(float x) { return x + 100.0f; } constant float amount = 3.0f; float choose(float x) { return local(x) * amount; }";
	std::string diagnostic;
	if (!compile({mainSource, first, second}, directory + "/lookup.spv", diagnostic)) {
		std::fprintf(stderr, "lookup: %s\n", diagnostic.c_str());
		return 1;
	}

	const char* pointerMain = R"(
		using namespace metal;
		float from_device(device float*); float from_constant(constant float*);
		float from_thread(thread float*); float from_threadgroup(threadgroup float*);
		kernel void source_pointers(device float* out [[buffer(0)]], constant float* in [[buffer(1)]],
			uint i [[thread_position_in_grid]]) {
			thread float local = 3.0f; threadgroup float shared; if (i == 0) shared = 4.0f;
			threadgroup_barrier(mem_flags::mem_threadgroup);
			out[i] = from_device(out) + from_constant(in) + from_thread(&local) + from_threadgroup(&shared);
		}
	)";
	const char* pointerLibrary = R"(
		using namespace metal;
		float from_device(device float* p) { return p[0]; }
		float from_constant(constant float* p) { return p[0]; }
		float from_thread(thread float* p) { return p[0]; }
		float from_threadgroup(threadgroup float* p) { return p[0]; }
	)";
	if (!compile({pointerMain, pointerLibrary}, directory + "/pointers.spv", diagnostic)) {
		std::fprintf(stderr, "pointers: %s\n", diagnostic.c_str());
		return 1;
	}
	const char* renderMain = R"(
		using namespace metal;
		float4 library_color();
		vertex float4 source_vertex(uint i [[vertex_id]]) {
			float2 p[3] = { {-1,-1}, {3,-1}, {-1,3} }; return float4(p[i], 0, 1);
		}
		fragment float4 source_fragment() { return library_color(); }
	)";
	const char* renderLibrary = "using namespace metal; constant float shade = 0.25f; float4 library_color() { return float4(shade); }";
	if (!compile({renderMain, renderLibrary}, directory + "/render.spv", diagnostic)) {
		std::fprintf(stderr, "render: %s\n", diagnostic.c_str());
		return 1;
	}

	const char* missingMain = "using namespace metal; float absent(float); kernel void k(device float* out [[buffer(0)]]) { out[0] = absent(1.0f); }";
	if (!failsWith({missingMain, first}, "absent")) return 1;
	const char* mismatchMain = "using namespace metal; float mismatch(float); kernel void k(device float* out [[buffer(0)]]) { out[0] = mismatch(1.0f); }";
	const char* mismatchLibrary = "using namespace metal; float mismatch(float2 x) { return x.x; }";
	if (!failsWith({mismatchMain, mismatchLibrary}, "mismatch")) return 1;
	const char* cycleMain = "using namespace metal; float from_a(float); kernel void k(device float* out [[buffer(0)]]) { out[0] = from_a(1.0f); }";
	const char* cycleA = "using namespace metal; float from_b(float); float from_a(float x) { return from_b(x); }";
	const char* cycleB = "using namespace metal; float from_a(float); float from_b(float x) { return from_a(x); }";
	if (!failsWith({cycleMain, cycleA, cycleB}, "from_a")) return 1;
	return 0;
}
