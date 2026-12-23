// EXPECT: valid
// MSL 2.12.1: size(), max_size() and empty() are constants, front() and back() are elements, of an entry point's
// parameter and of a helper's.
// DISASM-NOT: ArrayDynamicIndexing
#include <metal_stdlib>
using namespace metal;
float f(thread const array<texture2d<float>, 3>& t) {
    static_assert(t.size() == 3 && t.max_size() == 3 && !t.empty(), "");
    return t.front().read(uint2(0)).x + t.back().read(uint2(0)).x;
}
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 3> a, array<sampler, 2> s) {
    static_assert(a.size() == 3 && s.size() == 2, "");
    o[0] = f(a) + a.back().sample(s.front(), float2(0)).x;
}
