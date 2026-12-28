// EXPECT: valid
// DISASM: Fma
// SPIRV-Cross marks the helpers of its exact float operations with [[clang::optnone]].
#include <metal_stdlib>
using namespace metal;
template<typename T>
[[clang::optnone]] T spvFAdd(T l, T r) { return fma(T(1), l, r); }
[[clang::optnone]] float twice(float x) { return x + x; }
kernel void k(device float2* out [[buffer(0)]]) {
	out[0] = spvFAdd(out[1], out[2]);
	out[3].x = spvFAdd(twice(out[4].x), out[5].y);
}
