// EXPECT: error the struct "S" is declared after the template that names it
// C++17 [basic.lookup.qual]: a local hides the unqualified name only, so ::S has to be declared above the template.
#include <metal_stdlib>
using namespace metal;
template <typename T> int g(T t) { int S = t.x; return int(sizeof(::S)) + S; }
struct S { int x; };
kernel void k(device int *o [[buffer(0)]]) { S s = { 1 }; o[0] = g(s); }
