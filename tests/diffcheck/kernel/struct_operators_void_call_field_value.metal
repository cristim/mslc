// RUN: grid=16 local=8 cases=3
// A void operator() used as a statement, operator() on a struct-typed field (h.f(x)), and the value of a compound
// assignment and of a prefix step used in an expression; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct Acc { float k; void operator()(thread float& x) const { x = x * k + 1.0; } };
struct Holder { Acc f; float pad; };
struct V {
  float x;
  thread V& operator+=(V o) thread { x += o.x; return *this; }
  thread V& operator++() thread { x += 2.0; return *this; }
};

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  Acc a = Acc{3.0};
  float v = float(g);
  a(v);
  a(v);
  Holder h = Holder{Acc{0.5}, 0.0};
  float w = float(g) + 1.0;
  h.f(w);
  V p = V{float(g)};
  V q = V{1.0};
  float s = (p += q).x;
  V c = ++p;
  r[g * 4 + 0] = v;
  r[g * 4 + 1] = w;
  r[g * 4 + 2] = s * 100.0 + p.x;
  r[g * 4 + 3] = c.x;
}
