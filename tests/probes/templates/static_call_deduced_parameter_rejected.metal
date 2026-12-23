// EXPECT: error "T::n" names a member of a template parameter that is being deduced
// Refs #555. While T is deduced, "T::n" is not the namespace T's n.
#include <metal_stdlib>
using namespace metal;
namespace T { enum { n = 0 }; }
template <typename T> enable_if_t<(T::n > 0), uint> g(T t, uint a) { return 1u; }
template <typename T> uint g(T t, float a) { return 2u; }
struct S { uint q; enum { n = 1 }; };
kernel void m(device uint* o [[buffer(0)]]) { S s; s.q = 0u; o[0] = g(s, 1u); }
