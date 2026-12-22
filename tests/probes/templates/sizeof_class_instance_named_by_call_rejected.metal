// EXPECT: error wrong size
// Refs cristim/mslc#548: the instance named only by the call has its own size, so this assertion fails.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; T w; };
template <typename T> uint s(T x) { static_assert(sizeof(T) == 4, "wrong size"); return 0u; }
kernel void k(device uint *o [[buffer(0)]])
{ o[0] = s(B<uint>{ 1, 2 }); }
