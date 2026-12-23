// EXPECT: error redefinition of "a" in the same scope
//
// One list cannot use a name twice.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_duplicate_name_rejected(device float *o [[buffer(0)]])
{
    auto [a, a] = P{ o[0], 1 }; o[0] = a;
}
