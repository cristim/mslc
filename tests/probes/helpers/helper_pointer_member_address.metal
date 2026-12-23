// EXPECT: valid
// A pointer to a member of a buffer element is a pointer argument.
#include <metal_stdlib>
using namespace metal;
struct S { float x; float y; };
void g(device float* p, uint i, float v) { p[i] = v; }
kernel void helper_pointer_member_address(device float* out [[buffer(0)]],
                                                   device S* s [[buffer(1)]],
                                                   uint i [[thread_position_in_grid]])
{ g(&s[i].x, i, 1.0f); }
