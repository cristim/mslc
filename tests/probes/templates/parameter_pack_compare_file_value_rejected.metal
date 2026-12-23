// EXPECT: error whether the "<" after "count" compares or opens a template argument list is not decided
// Refs #552: "count" is the constant here, and N::count is not visible.
#include <metal_stdlib>
using namespace metal;
constant uint count = 1u;
namespace N { template <int A, int B> uint count(uint a) { return a; } }
uint g(bool a, bool b, bool c) { return uint(a) * 4u + uint(b) * 2u + uint(c); }
template <typename... Ts> uint f(uint lim, Ts... xs) { return g(count < 4u, lim > (xs)...); }
kernel void parameter_pack_compare_file_value_rejected(device uint *o [[buffer(0)]]) { o[0] = f(2u, 1u, 3u); }
