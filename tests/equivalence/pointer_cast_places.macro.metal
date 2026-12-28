// The spellings MoltenVK's command shaders use; the expanded file writes the same places the long way.
#include <metal_stdlib>
using namespace metal;
template<typename T>
static inline void copy(device T* to, constant T* from) { to[0] = from[1]; }
template<typename T>
[[clang::optnone]] T add(T l, T r) { return fma(T(1), l, r); }
kernel void k(device void* out [[buffer(0)]], constant void* in [[buffer(1)]], constant uint& at [[buffer(2)]],
	device float* sum [[buffer(3)]]) {
	copy(&((device uint*)out)[at], &((constant uint*)in)[2]);
	device auto* p = (device ushort*)out;
	p[at] = 3;
	sum[0] = add(sum[1], sum[2]);
}
