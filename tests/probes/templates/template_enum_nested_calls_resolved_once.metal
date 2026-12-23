// EXPECT: valid
// DISASM-NO-MATCH: %int_3_[0-9][0-9][0-9]
// Nested template calls with an enum argument are resolved once each, not once per enclosing call: repeated
// resolution leaves hundreds of duplicate constants at this depth.
#include <metal_stdlib>
using namespace metal;
enum E { a = 2, b };
template <typename T> constexpr T f(T x) { return x; }
kernel void k(device int* o [[buffer(0)]]) { E e = f(f(f(f(f(f(b)))))); o[0] = e; }
