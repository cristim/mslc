// RUN: grid=16 local=8 cases=3
// Member operators of one struct that return different types, chosen by the operand's type, beside a free operator
// of the same symbol on another struct; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct V { float x; };
struct W { int n; };
struct M {
  float x;
  V operator-(float s) const { return V{x - s}; }
  W operator-(int s) const { return W{int(x) - s - 500}; }
  float operator-(M o) const { return x - o.x; }
};
W operator-(W a, W b) { return W{a.n - b.n}; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  M m = M{float(g) * 2.0};
  V mf = m - 0.5f;
  W mi = m - 4;
  float mm = m - M{1.0};
  W ww = W{int(g)} - W{3};
  r[g * 8 + 0] = mf.x;
  r[g * 8 + 1] = float(mi.n);
  r[g * 8 + 2] = mm;
  r[g * 8 + 3] = float(ww.n);
}
