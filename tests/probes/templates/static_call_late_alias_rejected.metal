// EXPECT: error the struct "Later" is declared after the template that names it
// Refs #555. "Later" is not spelled through T, so it has to be declared above the template even where T is Later.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint g(uint a) { using U = Later; return U::f(a); }
struct Later { static uint f(uint a) { return a + 5u; } };
kernel void m(device uint* o [[buffer(0)]]) { o[0] = g<Later>(o[1]); }
