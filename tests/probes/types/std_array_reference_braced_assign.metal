// EXPECT: valid
// DISASM: OpStore
// Assigning a braced list to a device array<T, N> reference strips the address space for the value initializer.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
kernel void std_array_reference_braced_assign(device S *s [[buffer(0)]]) {
	device array<uint, 4> &r = s->v;
	r = { 1u, 2u, 3u, 4u };
}
