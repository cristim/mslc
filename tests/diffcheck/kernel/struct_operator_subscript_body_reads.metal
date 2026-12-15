// RUN: grid=16 local=8 cases=4
// A reference argument beside a call, on the same variable, of an operator[] whose body does not write the member the
// copied-in place lies in, compared with Apple by value: a const member function of that member (also after a
// non-const call on a local copy of it), modf, frexp and sincos storing to a local or to another member, and a switch
// that stores to another member.
#include <metal_stdlib>
using namespace metal;

struct Sub {
  float val;
  float get() const { return val; }
  void add(float d) { val += d; }
};
struct Reads {
  Sub sub;
  float v[4];
  float whole;
  float f;
  thread float& operator[](int i) thread { Sub s = sub; s.add(1.0f); float p = sub.get() + s.get(); return v[int(p + float(i)) & 3]; }
  thread float& operator[](uint i) thread { float ip; float fr = modf(2.5f + float(i), ip); return v[int(ip + fr) & 3]; }
  thread float& operator[](short i) thread { int e; float m = frexp(8.0f * float(i + 1), e); return v[(e + int(m)) & 3]; }
  thread float& operator[](int2 i) thread { float c; float s = sincos(float(i.x), c); return v[int(s + c + 2.0f) & 3]; }
  thread float& operator[](uint2 i) thread { float fr = modf(2.5f + float(i.x), whole); return v[int(whole + fr) & 3]; }
  thread float& operator[](int3 i) thread { switch (i.x) { case 1: f = 1.0f; break; default: f += 2.0f; } return v[i.x & 3]; }
};

void addTo(thread float& x, float y) { x += y; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  float t = float(g);
  Reads a = Reads{Sub{2.0f + t}, {1.0f, 2.0f, 3.0f + t, 4.0f}, 0.0f, 5.0f};
  addTo(a.sub.val, a[1]);
  r[g * 4 + 0] = a.sub.val;
  addTo(a.v[1], a[uint(g & 3)]);
  addTo(a.v[2], a[short(g & 1)]);
  addTo(a.v[3], a[int2(int(g), 0)]);
  r[g * 4 + 1] = a.v[1] + a.v[2] * 100.0f + a.v[3] * 10000.0f;
  addTo(a.v[0], a[uint2(g, 0)]);
  r[g * 4 + 2] = a.v[0] + a.whole * 100.0f;
  addTo(a.v[1], a[int3(1, 0, 0)]);
  addTo(a.v[2], a[int3(int(g) + 2, 0, 0)]);
  r[g * 4 + 3] = a.v[1] + a.v[2] * 100.0f + a.f * 10000.0f;
}
