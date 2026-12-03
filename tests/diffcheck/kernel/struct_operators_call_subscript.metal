// RUN: grid=16 local=8 cases=3
// operator() and operator[] on struct values, including a call on a call's result and the overloads of one
// operator() by arity; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct Poly {
  float c0, c1, c2;
  float operator()(float x) const { return c0 + x * (c1 + x * c2); }
  float operator()(float x, float y) const { return x * c1 + y * c2 + c0; }
  float operator[](int i) const { return i == 0 ? c0 : i == 1 ? c1 : c2; }
  Poly operator()() const { return Poly{c2, c1, c0}; }
};

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  Poly p = Poly{1.0, float(g) - 3.0, 0.5};
  Poly q = p();
  r[g * 4 + 0] = p(float(g));
  r[g * 4 + 1] = p(2.0, float(g));
  r[g * 4 + 2] = q[0] * 10.0 + q[2] + p()(1.5);
  r[g * 4 + 3] = p[1] + p[int(g % 3u)];
}
