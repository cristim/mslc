// EXPECT: valid
// DISASM: OpEntryPoint
// Apple's compiler reports the call to spec() ambiguous; mslc picks the template whose length is
// fixed, as C++ partial ordering would (known-issues.md).
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static int spec(vec<T, N>) {
	return 10;
}

template <typename T>
static int spec(vec<T, 3>) {
	return 20;
}

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = spec(float3(1.0f));
}
