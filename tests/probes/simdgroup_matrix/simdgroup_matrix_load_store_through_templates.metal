// EXPECT: valid
// DISASM: BuiltIn SubgroupSize
// DISASM: OpControlBarrier
// A load and a store reached only through function templates still get their barriers, and the subgroup size they
// read is in the kernel's interface (spirv-val refuses the module otherwise).
#include <metal_stdlib>
using namespace metal;
template <typename T> inline void get(thread simdgroup_float8x8& m, device T* a) { simdgroup_load(m, a); }
template <typename M> inline void put(M m, device float* a) { simdgroup_store(m, a); }
kernel void k(device float* a [[buffer(0)]]) {
	simdgroup_float8x8 m;
	get(m, a);
	put(m, a + 64);
}
