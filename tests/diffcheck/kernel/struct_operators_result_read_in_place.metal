// RUN: grid=16 local=8 cases=3
// The result of an operator call read in place ((a * 2.5f).x, a call argument), where overloads of one operator
// return different structs and the operand's type chooses; free and member, compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct V { float x; };
struct W { int n; };
struct U { float x; };
V operator*(V a, float s) { return V{a.x * s}; }
W operator*(V a, int s) { return W{int(a.x) * s + 1000}; }
U operator*(V a, U b) { return U{a.x * b.x + 7.0}; }
struct M {
  float x;
  V operator-(float s) const { return V{x - s}; }
  W operator-(int s) const { return W{int(x) - s}; }
};

float takeV(V v) { return v.x + 0.5; }
int takeW(W w) { return w.n + 5; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  V a = V{float(g) + 1.0};
  M m = M{float(g) + 10.0};
  U u = U{3.0};
  r[g * 12 + 0] = (a * 2.5f).x;
  r[g * 12 + 1] = float((a * 3).n);
  r[g * 12 + 2] = (a * u).x;
  r[g * 12 + 3] = takeV(a * 2.5f);
  r[g * 12 + 4] = float(takeW(a * 3));
  r[g * 12 + 5] = (m - 1.5f).x;
  r[g * 12 + 6] = float((m - 4).n);
  r[g * 12 + 7] = takeV(m - 0.25f);
  r[g * 12 + 8] = float(takeW(m - 2));
  r[g * 12 + 9] = ((a * 2.0f) * 2.0f).x;
}
