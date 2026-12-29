// Copyright (C) 2026 Lubos Dolezel

#include <mslc/mslc.h>

#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

namespace {

struct Artifact {
	std::vector<uint8_t> spirv;
	std::string reflection;
	std::string diagnostic;
};

bool compileLibraries(const std::vector<const char*>& sources, Artifact& artifact, const MslcOptions* options = nullptr,
	const char* entryPoint = nullptr) {
	std::vector<MslcSourceUnit> units;
	for (const char* source: sources) units.push_back({ source, std::strlen(source), nullptr });
	if (!units.empty()) units.front().options = options;
	uint8_t* spirv = nullptr;
	size_t size = 0;
	char* reflection = nullptr;
	char* error = nullptr;
	const int status = entryPoint
		? mslc_translate_libraries_entry_point(units.data(), units.size(), entryPoint, &spirv, &size, &reflection, &error)
		: mslc_translate_libraries(units.data(), units.size(), &spirv, &size, &reflection, &error);
	if (spirv) artifact.spirv.assign(spirv, spirv + size);
	artifact.reflection = reflection ? reflection : "";
	artifact.diagnostic = error ? error : "";
	mslc_free(spirv);
	mslc_free(reflection);
	mslc_free(error);
	return status == 0;
}

bool compileOne(const char* source, Artifact& artifact) {
	uint8_t* spirv = nullptr;
	size_t size = 0;
	char* reflection = nullptr;
	char* error = nullptr;
	const int status = mslc_translate(source, std::strlen(source), nullptr, &spirv, &size, &reflection, &error);
	if (spirv) artifact.spirv.assign(spirv, spirv + size);
	artifact.reflection = reflection ? reflection : "";
	artifact.diagnostic = error ? error : "";
	mslc_free(spirv);
	mslc_free(reflection);
	mslc_free(error);
	return status == 0;
}

bool write(const std::string& path, const std::vector<uint8_t>& bytes) {
	FILE* output = std::fopen(path.c_str(), "wb");
	return output && std::fwrite(bytes.data(), 1, bytes.size(), output) == bytes.size()
		&& std::fclose(output) == 0;
}

bool validCase(const char* name, const std::vector<const char*>& sources, const std::string& directory,
	const std::vector<std::string>& reflectionNeedles = {}, const MslcOptions* options = nullptr) {
	Artifact artifact;
	if (!compileLibraries(sources, artifact, options)) {
		std::fprintf(stderr, "%s: %s\n", name, artifact.diagnostic.c_str());
		return false;
	}
	if (artifact.reflection.find("darling_mslc") != std::string::npos
		|| artifact.reflection.find("__mslc_source_unit_") != std::string::npos) {
		std::fprintf(stderr, "%s: an internal source-unit name reached reflection\n", name);
		return false;
	}
	for (const std::string& needle: reflectionNeedles) {
		if (artifact.reflection.find(needle) == std::string::npos) {
			std::fprintf(stderr, "%s: reflection lacks %s\n", name, needle.c_str());
			return false;
		}
	}
	return write(directory + "/" + name + ".spv", artifact.spirv);
}

bool failsWith(const std::vector<const char*>& sources, const std::vector<std::string>& needles) {
	Artifact artifact;
	if (compileLibraries(sources, artifact)) return false;
	for (const std::string& needle: needles) {
		if (artifact.diagnostic.find(needle) == std::string::npos) return false;
	}
	return artifact.diagnostic.find("darling_mslc") == std::string::npos
		&& artifact.diagnostic.find("__mslc_source_unit_") == std::string::npos;
}

}

int main(int argc, char** argv) {
	if (argc != 2) return 2;
	const std::string directory = argv[1];
	const char* header = "#include <metal_stdlib>\nusing namespace metal;\n";
	const char* library = "#include <metal_stdlib>\nusing namespace metal;\nfloat twice(float x){return x*2;}";
	const auto source = [&](const char* body) { return std::string(header) + body; };
	const std::string base = source("float twice(float); kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i]=twice(b[i]);}");
	const std::string member = source("float twice(float); float4 sample(texture2d<float> t,sampler s,float2 p){return t.sample(s,p,level(0));} kernel void k(device float4*b[[buffer(0)]],texture2d<float> t[[texture(0)]],sampler s[[sampler(0)]],uint i[[thread_position_in_grid]]){b[i]=sample(t,s,float2(0))*twice(1);}");
	const std::string attr = source("float twice(float); float buffer(float x){return x;} kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i]=twice(buffer(b[i]));}");
	const std::string swizzle = source("float twice(float); constant float x=3; kernel void k(device float4*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i].x=twice(b[i].x+x);}");
	const std::string fconst = source("float twice(float); constant bool useIt[[function_constant(0)]]; kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i]=useIt?twice(b[i]):0;}");
	const std::string argname = source("float twice(float); float output(float v){return v;} kernel void k(device float*output[[buffer(0)]],uint i[[thread_position_in_grid]]){output[i]=twice(1);}");
	const std::string overload = source("float twice(float); int twice(int v){return v*2;} kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i]=twice(b[i])+twice(1);}");
	const std::string sameKernel = source("float twice(float); kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i]=twice(b[i]);}");
	const std::string kernelLibrary = source("float twice(float x){return x*2;} kernel void k(device float*b[[buffer(0)]]){b[0]=1;}");
	const std::string stageMain = source("float shade(float); vertex float4 sameV(uint i[[vertex_id]]){float2 p[3]={{-1,-1},{3,-1},{-1,3}};return float4(p[i],0,1);} fragment float4 sameF(){return float4(shade(1));}");
	const std::string stageLibrary = source("float shade(float x){return x;} vertex float4 sameV(uint i[[vertex_id]]){return float4(i);} fragment float4 sameF(){return float4(0);}");
	const std::string shared = source("struct P{float2 a;}; float sum(P); kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){P p; p.a=float2(b[i]); b[i]=sum(p);}");
	const std::string sharedLibrary = source("struct P{float2 a;}; float sum(P p){return p.a.x+p.a.y;}");
	const std::string namespaced = source("namespace lib{float twice(float);} kernel void k(device float*b[[buffer(0)]],uint i[[thread_position_in_grid]]){b[i]=lib::twice(b[i]);}");
	const std::string namespacedLibrary = source("namespace lib{float twice(float x){return x*2;}}");
	const std::string aliasMain = source("typedef float2 V; float total(V); kernel void k(device float*b[[buffer(0)]]){b[0]=total(V(2));}");
	const std::string aliasLibrary = source("typedef float2 V; float total(V v){return v.x+v.y;}");
	const std::string enumMain = source("enum E{one=1,two=2}; float number(E); kernel void k(device float*b[[buffer(0)]]){b[0]=number(two);}");
	const std::string enumLibrary = source("enum E{one=1,two=2}; float number(E v){return float(v);}");
	const std::string pointerMain = source("struct P{float2 a;}; float pointed(device P*); kernel void k(device P*p[[buffer(0)]],device float*b[[buffer(1)]]){b[0]=pointed(p);}");
	const std::string pointerLibrary = source("struct P{float2 a;}; float pointed(device P*p){return p->a.x;}");
	const std::string referenceMain = source("struct P{float2 a;}; float referred(thread P&); kernel void k(device float*b[[buffer(0)]]){P p; p.a=float2(2); b[0]=referred(p);}");
	const std::string referenceLibrary = source("struct P{float2 a;}; float referred(thread P&p){return p.a.x+p.a.y;}");
	const std::string arrayMain = source("float arrayTotal(array<float,2>); kernel void k(device float*b[[buffer(0)]]){b[0]=arrayTotal(array<float,2>{2,3});}");
	const std::string arrayLibrary = source("float arrayTotal(array<float,2> a){return a[0]+a[1];}");
	const std::string resourceMain = source("float sampled(texture2d<float>,sampler); kernel void k(device float*b[[buffer(0)]],texture2d<float>t[[texture(0)]],sampler s[[sampler(0)]]){b[0]=sampled(t,s);}");
	const std::string resourceLibrary = source("float sampled(texture2d<float>t,sampler s){return t.sample(s,float2(0.5),level(0)).x;}");
	const std::string constantsMain = source("constant float mainBias[[function_constant(4)]]; float scaled(float); kernel void k(device float*b[[buffer(0)]]){b[0]=scaled(5)+mainBias;}");
	const std::string constantsLibrary = source("constant float libraryScale[[function_constant(17)]]; float scaled(float x){return x*libraryScale;}");
	const char* lookupMain = "using namespace metal; float choose(float); kernel void source_lookup(device float* out [[buffer(0)]]) { out[0] = choose(10.0f); }";
	const char* firstLibrary = "using namespace metal; static float local(float x) { return x + 1.0f; } constant float amount = 2.0f; float choose(float x) { return local(x) * amount; }";
	const char* secondLibrary = "using namespace metal; static float local(float x) { return x + 100.0f; } constant float amount = 3.0f; float choose(float x) { return local(x) * amount; }";
	const char* oldPointerMain = R"(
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
	const char* oldPointerLibrary = R"(
		using namespace metal;
		float from_device(device float* p) { return p[0]; }
		float from_constant(constant float* p) { return p[0]; }
		float from_thread(thread float* p) { return p[0]; }
		float from_threadgroup(threadgroup float* p) { return p[0]; }
	)";
	const char* renderMain = R"(
		using namespace metal;
		float4 library_color();
		vertex float4 source_vertex(uint i [[vertex_id]]) {
			float2 p[3] = { {-1,-1}, {3,-1}, {-1,3} }; return float4(p[i], 0, 1);
		}
		fragment float4 source_fragment() { return library_color(); }
	)";
	const char* renderLibrary = "using namespace metal; constant float shade = 0.25f; float4 library_color() { return float4(shade); }";
	const std::string meshMain = source(R"(
		struct V { float4 position [[position]]; };
		float twice(float);
		[[mesh]] void triangle(mesh<V, void, 3, 1, topology::triangle> output) {
			output.set_vertex(0, { float4(twice(-0.25f), -0.5f, 0, 1) });
			output.set_vertex(1, { float4(0.5f, -0.5f, 0, 1) });
			output.set_vertex(2, { float4(0, 0.5f, 0, 1) });
			output.set_indices(0, uchar3(0, 1, 2));
			output.set_primitive_count(1);
		}
		[[mesh]] void point(mesh<V, void, 1, 1, topology::point> output) {
			output.set_vertex(0, { float4(0, 0, 0, 1) });
			output.set_index(0, 0);
			output.set_primitive_count(1);
		}
	)");
	Artifact meshEntry;
	if (!compileLibraries({meshMain.c_str(), library}, meshEntry, nullptr, "triangle")
		|| meshEntry.reflection.find("\"name\": \"triangle\"") == std::string::npos
		|| meshEntry.reflection.find("\"name\": \"point\"") != std::string::npos
		|| !write(directory + "/mesh-source-library.spv", meshEntry.spirv)) {
		std::fprintf(stderr, "mesh entry with a source dynamic library: %s\n", meshEntry.diagnostic.c_str());
		return 1;
	}
	const std::string tier2Imageblock = source(R"(
		struct Args { texture2d<float, access::read> image [[id(0)]]; };
		struct Cell { float value; };
		float twice(float);
		kernel void k(constant Args* args [[buffer(0)]], device float* out [[buffer(1)]],
			imageblock<Cell, imageblock_layout_explicit> block) {
			auto cell = block.data(ushort2(0));
			cell->value = twice(args[1].image.read(uint2(0)).x);
			*out = cell->value;
		}
	)");
	MslcOptions tier2;
	mslc_default_options(&tier2);
	tier2.argumentBuffersTier2 = 1;
	if (!validCase("tier2-imageblock", {tier2Imageblock.c_str(), library}, directory,
			{"\"resource_heap\"", "\"width_spec_id\""}, &tier2)
		|| !failsWith({tier2Imageblock.c_str(), library}, {"argument buffer"})) return 1;

	if (!validCase("base", {base.c_str(), library}, directory)
		|| !validCase("member", {member.c_str(), library}, directory)
		|| !validCase("attr", {attr.c_str(), library}, directory)
		|| !validCase("swizzle", {swizzle.c_str(), library}, directory)
		|| !validCase("fconst", {fconst.c_str(), library}, directory, {"\"name\": \"useIt\""})
		|| !validCase("argname", {argname.c_str(), library}, directory, {"\"name\": \"output\""})
		|| !validCase("overload", {overload.c_str(), library}, directory)
		|| !validCase("samekernel", {sameKernel.c_str(), kernelLibrary.c_str()}, directory)
		|| !validCase("entry-stages", {stageMain.c_str(), stageLibrary.c_str()}, directory)
		|| !validCase("sharedstruct", {shared.c_str(), sharedLibrary.c_str()}, directory)
		|| !validCase("namespace", {namespaced.c_str(), namespacedLibrary.c_str()}, directory)
		|| !validCase("signature-alias", {aliasMain.c_str(), aliasLibrary.c_str()}, directory)
		|| !validCase("signature-enum", {enumMain.c_str(), enumLibrary.c_str()}, directory)
		|| !validCase("signature-pointer", {pointerMain.c_str(), pointerLibrary.c_str()}, directory)
		|| !validCase("signature-reference", {referenceMain.c_str(), referenceLibrary.c_str()}, directory)
		|| !validCase("signature-array", {arrayMain.c_str(), arrayLibrary.c_str()}, directory)
		|| !validCase("signature-resources", {resourceMain.c_str(), resourceLibrary.c_str()}, directory)
		|| !validCase("library-fconst", {constantsMain.c_str(), constantsLibrary.c_str()}, directory,
			{"\"name\": \"mainBias\"", "\"name\": \"libraryScale\""})
		|| !validCase("lookup", {lookupMain, firstLibrary, secondLibrary}, directory)
		|| !validCase("pointers", {oldPointerMain, oldPointerLibrary}, directory)
		|| !validCase("render", {renderMain, renderLibrary}, directory)) return 1;

	const std::string templateMain = source("float transformed(float); kernel void k(device float*b[[buffer(0)]]){b[0]=transformed(b[0]);}");
	const std::string templateLibrary = source("template<typename T>T private_op(T x){return x+T(2);} float transformed(float x){return private_op(x);}");
	if (!validCase("template", {templateMain.c_str(), templateLibrary.c_str()}, directory)) return 1;

	const std::string unusedLibrary = source("constant float privateValue=7; float unrelated(float x){return x+privateValue;}");
	Artifact ordinary;
	Artifact withUnused;
	const std::string independent = source("kernel void independent(device float*b[[buffer(0)]]){b[0]+=1;}");
	if (!compileOne(independent.c_str(), ordinary) || !compileLibraries({independent.c_str(), unusedLibrary.c_str()}, withUnused)
		|| ordinary.spirv != withUnused.spirv || ordinary.reflection != withUnused.reflection) {
		std::fprintf(stderr, "unused library changed the executable\n");
		return 1;
	}

	const std::string mismatchMain = source("struct P{float2 a;}; float sum(P); kernel void k(device float*b[[buffer(0)]]){P p; b[0]=sum(p);}");
	const std::string mismatchLibrary = source("struct P{float2 a; float b;}; float sum(P p){return p.a.x+p.b;}");
	if (!failsWith({mismatchMain.c_str(), mismatchLibrary.c_str()}, {"sum(P)", "source unit 1", "struct \"P\""})) return 1;
	const std::string staticLibrary = source("static float twice(float x){return x*2;}");
	if (!failsWith({base.c_str(), staticLibrary.c_str()}, {"twice", "never defined"})) return 1;
	const char* missingMain = "using namespace metal; float absent(float); kernel void k(device float* out [[buffer(0)]]) { out[0] = absent(1.0f); }";
	if (!failsWith({missingMain, firstLibrary}, {"absent"})) return 1;
	const char* oldMismatchMain = "using namespace metal; float mismatch(float); kernel void k(device float* out [[buffer(0)]]) { out[0] = mismatch(1.0f); }";
	const char* oldMismatchLibrary = "using namespace metal; float mismatch(float2 x) { return x.x; }";
	if (!failsWith({oldMismatchMain, oldMismatchLibrary}, {"mismatch"})) return 1;
	const char* cycleMain = "using namespace metal; float from_a(float); kernel void k(device float* out [[buffer(0)]]) { out[0] = from_a(1.0f); }";
	const char* cycleA = "using namespace metal; float from_b(float); float from_a(float x) { return from_b(x); }";
	const char* cycleB = "using namespace metal; float from_a(float); float from_b(float x) { return from_a(x); }";
	if (!failsWith({cycleMain, cycleA, cycleB}, {"from_a"})) return 1;
	return 0;
}
