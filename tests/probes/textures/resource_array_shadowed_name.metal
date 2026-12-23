// EXPECT: valid
// A local that hides the parameter is the one size() and sizeof see.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], array<texture2d<float>, 4> t) {
    {
        array<float, 2> t = {1.0f, 2.0f};
        static_assert(t.size() == 2 && sizeof(t) == 8, "");
        o[0] = t.size();
    }
    o[1] = t.size();
}
