// RUN: grid=16 local=8 cases=3
// A non-const member function writes the local (or member, or element) it is called on; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct Inner { float sum; int n; void add(float v) { sum += v; n++; } float total() { add(0.5f); return sum; } };
struct Outer { Inner in; Inner arr[2]; float pad; };
float feed(thread Inner& i) { i.add(2.0f); return i.sum; }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  Inner a = {0.0, 0};
  a.add(1.0f); a.add(float(g));
  Outer o = {{1.0, 0}, {{2.0, 0}, {3.0, 0}}, 0.0};
  o.in.add(4.0f);
  o.arr[1].add(5.0f);
  uint i = g & 1u;
  o.arr[i].add(6.0f);
  float t = a.total();
  float f = feed(a);
  r[g*4+0] = a.sum + t + f + float(a.n);
  r[g*4+1] = o.in.sum;
  r[g*4+2] = o.arr[0].sum + o.arr[1].sum * 10.0f;
  r[g*4+3] = float(o.arr[1].n + o.in.n);
}
