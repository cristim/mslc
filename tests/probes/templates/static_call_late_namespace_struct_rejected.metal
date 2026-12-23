// EXPECT: error "N::S::f" is declared after the class template that uses it
// Refs #555. The template's definition sees M::S through N; the N::S declared below it must not be called instead.
#include <metal_stdlib>
using namespace metal;
namespace M { struct S { static uint f(uint a) { return a + 100u; } }; }
namespace N { using namespace M; }
template <typename T> struct C { static uint g(uint a) { return N::S::f(a); } };
namespace N { struct S { static uint f(uint a) { return a + 5u; } }; }
kernel void m(device uint* o [[buffer(0)]]) { o[0] = C<uint>::g(o[1]); }
