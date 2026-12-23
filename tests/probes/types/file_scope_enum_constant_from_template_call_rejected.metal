// EXPECT: error the constant "g" has the enum type E, and an integer does not convert to it
// A file-scope initialiser that calls a function template with an enum argument is refused (mslc does not fold
// the call), with no crash: there is no function to resolve the call from.
#include <metal_stdlib>
using namespace metal;
enum E { a = 2, b };
template <typename T> constexpr T f(T x) { return x; }
constant E g = f(b);
kernel void k(device int* o [[buffer(0)]]) { o[0] = g; }
