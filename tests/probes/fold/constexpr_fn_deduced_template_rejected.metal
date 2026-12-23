// A plain function beside a template of the name is not chosen: the template may be the better match.
// EXPECT: error template arguments of "f" are not deduced in a constant
#include <metal_stdlib>
using namespace metal;

template <typename T> constexpr int f(T x) { return 2; }
constexpr int f(int x) { return 1; }
static_assert(f(1.5f) == 2, "the template is exact");
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
