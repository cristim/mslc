// EXPECT: error the struct "S" is declared after the template that names it
// C++17 [temp.nondep]: a name that does not depend on a parameter is looked up at the definition, also when a call
// binds T to the struct.
#include <metal_stdlib>
using namespace metal;
template <typename T> int g(T t) { S q = t; return q.x; }
struct S { int x; };
kernel void k(device int *o [[buffer(0)]]) { S s = { 1 }; o[0] = g(s); }
