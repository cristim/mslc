// EXPECT: error the struct "S" is declared after the template that names it
// Refs #532. "T::k" finds the member of the bound struct; "S::k" still needs S to be declared above the template.
#include <metal_stdlib>
using namespace metal;
template <typename T> int g() { int a = T::k; return a + S::k; }
struct S { static constexpr constant int k = 7; int x; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = g<S>(); }
