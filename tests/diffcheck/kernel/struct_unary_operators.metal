// RUN: grid=16 local=8 cases=3
// Unary operator overloads on structs, member and free, beside the binary operator of the same symbol and chained
// with it; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct Q {
  float x, y;
  Q operator-() const { return Q{-x, -y}; }
  Q operator-(Q o) const { return Q{x - o.x, y - o.y}; }
  Q operator+() const { return Q{x + 0.5, y}; }
  bool operator!() const { return x == y; }
  Q operator~() const { return Q{y, x}; }
};
namespace ns {
  struct W { int n; };
  W operator-(W w) { return W{-w.n}; }
  W operator~(W w) { return W{w.n ^ 0x55}; }
  W operator+(W a, W b) { return W{a.n + b.n}; }
}

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  Q a = Q{float(g), 2.0};
  Q b = Q{1.5, float(g) - 4.0};
  Q c = -a - -b;
  ns::W w = ns::W{int(g) - 5};
  ns::W v = ~(-w) + ns::W{3};
  r[g * 8 + 0] = c.x;
  r[g * 8 + 1] = c.y;
  r[g * 8 + 2] = (+a).x + (~b).y;
  r[g * 8 + 3] = (!a ? 1.0 : 2.0) + (!Q{3.0, 3.0} ? 10.0 : 20.0);
  r[g * 8 + 4] = float(v.n);
  r[g * 8 + 5] = float((-(-w)).n);
}
