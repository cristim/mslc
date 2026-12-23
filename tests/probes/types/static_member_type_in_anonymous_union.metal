// EXPECT: valid
// The type of an anonymous union's member can be the first use of a class template that has a static data member:
// that member belongs to the template's instance and not to the union.
// DISASM-MATCH: OpConstant %int 5
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Tr { static constexpr constant int k = 5; typedef T type; };
struct S { union { Tr<float>::type x; uint y; }; int z; };
kernel void m(device int* o [[buffer(0)]], device S* s [[buffer(1)]]) { o[0] = int(s->y) + s->z + Tr<float>::k; }
