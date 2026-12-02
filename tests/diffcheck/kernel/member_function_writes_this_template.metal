// RUN: grid=16 local=8 cases=3
// A non-const member function writes the local (or member, or element) it is called on; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Acc { T s; void add(T v) { s += v; } T twice(T v) { add(v); add(v); return s; } };
struct W { Acc<float> f; int pad; };
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  Acc<float> a = {1.0f};
  float t = a.twice(float(g));
  W w = {{2.0f}, 0};
  w.f.add(w.f.s);
  w.f.add(a.s);
  a.add(a.s);
  r[g*3] = t; r[g*3+1] = w.f.s; r[g*3+2] = a.s;
}
