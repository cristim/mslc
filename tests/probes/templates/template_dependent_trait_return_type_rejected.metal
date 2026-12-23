// EXPECT: error the trait "is_enum" depends on a type that is not deduced yet
// A trait of T inside conditional_t inside enable_if_t, in a return type, is refused for every T (known-issues.md).
#include <metal_stdlib>
using namespace metal;
template <typename T> enable_if_t<true, conditional_t<!is_enum_v<T>, T, int>> pass(T x) { return int(x); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = pass(o[1]); }
