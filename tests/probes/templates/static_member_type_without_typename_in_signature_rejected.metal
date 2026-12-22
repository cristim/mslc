// EXPECT: error only with "typename" before it
// [temp.res]: without typename T::b is not a type, so C++ drops the first g and calls the second. mslc stops
// instead of keeping the first.
#include <metal_stdlib>
using namespace metal;
struct S { typedef uint b; };
template <typename T> enable_if_t<(sizeof(T::b) > 0), uint> g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void static_member_type_without_typename_in_signature_rejected(device uint *o [[buffer(0)]]) { o[0] = g<S>(1u); }
