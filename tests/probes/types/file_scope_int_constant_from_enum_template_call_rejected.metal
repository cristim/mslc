// EXPECT: error a constant's initialiser has to be a value that can be worked out from the declarations before it
// As file_scope_enum_constant_from_template_call_rejected, for an int constant.
#include <metal_stdlib>
using namespace metal;
enum E { a = 2, b };
template <typename T> constexpr T f(T x) { return x; }
constant int g = f(b);
kernel void k(device int* o [[buffer(0)]]) { o[0] = g; }
