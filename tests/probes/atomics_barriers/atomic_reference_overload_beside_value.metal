// EXPECT: valid
// MSL 6.16: an atomic reference overload does not take a value, which picks the float one.
// DISASM-NOT: OpAtomic
#include <metal_stdlib>
using namespace metal;
float f(device atomic_uint& a) { return 1.0f; }
float f(float x) { return x; }
kernel void k(device atomic_uint* c [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]])
{ o[0] = uint(f(3.0f)); }
