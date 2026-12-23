// EXPECT: error is a pointer, a texture or a sampler
//
// mslc does not lower a binding that names a pointer member.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
struct Q { device float *p; int n; };
kernel void structured_binding_pointer_member_rejected(device Q *s [[buffer(0)]], device float *o [[buffer(1)]])
{
    device auto& [a, b] = s[0];
    o[0] = b;
}
