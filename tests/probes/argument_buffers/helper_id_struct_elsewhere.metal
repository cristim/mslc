// EXPECT: valid
// A struct of data with [[id]] members stays plain data where it is not in an argument buffer, though AB nests it: a
// helper takes it from a plain buffer's array, from a program constant and from AB, and copies it.
#include <metal_stdlib>
using namespace metal;
struct D { float j; float k [[id(3)]]; };
struct AB { texture2d<float> t; D d; };
struct W { D a; D b[3]; };
constant D c = { 1, 2 };
static float g(constant D &d) { return d.k; }
static float copied(constant D &d) { D x = d; return x.j + sizeof(d); }
static D returned(constant D &d) { return d; }
static float h(constant W &w, int i) { return g(w.b[i]) + copied(w.a) + returned(w.a).k; }
kernel void k(constant W &s [[buffer(0)]], device float *o [[buffer(1)]], constant AB &q [[buffer(2)]]) {
  o[0] = h(s, 2) + g(c) + g(q.d) + copied(q.d) + q.t.read(uint2(0)).x;
}
