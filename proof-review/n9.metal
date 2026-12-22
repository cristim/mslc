// EXPECT valid overloads and a function template take a pointer member; device writes through a constant struct
#include <metal_stdlib>
using namespace metal;
struct T { float a; };
struct S { device T *t; constant T *c; device float *p; };
float f(device T *t) { return t->a; }
float f(constant T *t) { return t[1].a; }
template <typename U> U first(device U *p) { return p[0]; }
kernel void s9(constant S &s [[buffer(0)]])
{ s.t->a = f(s.c) + f(s.t) + first(s.p); s.t[2].a++; }
