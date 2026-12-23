// EXPECT: error cannot hold mem_flags, since
// Nor in a member of a buffer struct, behind a member pointer included.
#include <metal_stdlib>
using namespace metal;
struct Inner { mem_flags f[2]; };
struct Outer { uint n; device Inner* inner; };
kernel void k(constant Outer& in [[buffer(0)]], device uint* o [[buffer(1)]]) {
  o[0] = in.n;
}
