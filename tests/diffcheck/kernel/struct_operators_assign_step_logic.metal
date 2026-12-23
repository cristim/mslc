// RUN: grid=16 local=8 cases=3
// Struct operator overloads beyond the plain binary and unary ones: compound assignment (member returning a
// reference, free returning a reference, free returning void), prefix and postfix steps (member and free), && and
// || (both operands are evaluated, as in C++), and several members of one operator; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct V {
  float x, y;
  thread V& operator+=(V o) thread { x += o.x; y += o.y; return *this; }
  thread V& operator*=(float s) thread { x *= s; y *= s; return *this; }
  V operator++(int) { V before = *this; x += 1.0; return before; }
  thread V& operator--() thread { y -= 1.0; return *this; }
  V operator*(float s) const { return V{x * s, y * s}; }
  V operator*(V o) const { return V{x * o.x, y * o.y}; }
  bool operator&&(V o) const { return x > 0.0 && o.x > 0.0; }
  bool operator||(V o) const { return x > 0.0 || o.x > 0.0; }
};
thread V& operator-=(thread V& a, V b) { a.x -= b.x; a.y -= b.y; return a; }
void operator/=(thread V& a, float s) { a.x /= s; a.y /= s; }
thread V& operator++(thread V& a) { a.x += 10.0; return a; }

struct W { int n; };
W operator--(thread W& w, int) { W before = w; w.n -= 3; return before; }
void operator<<=(thread W& w, int s) { w.n <<= s; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  V a = V{float(g) - 4.0, 2.0};
  V b = V{1.5, float(g)};
  a += b;
  a *= 2.0;
  a -= V{0.25, 0.5};
  a /= 4.0;
  V before = a++;
  --a;
  ++b;
  V m = a * 3.0;
  V n = a * b;
  W w = W{int(g) + 9};
  W old = w--;
  w <<= 2;
  for (V it = V{0.0, 0.0}; it.x < 3.0; ++it) { a += V{1.0, 0.0}; }
  r[g * 12 + 0] = a.x;
  r[g * 12 + 1] = a.y;
  r[g * 12 + 2] = before.x + before.y;
  r[g * 12 + 3] = b.x * 100.0 + b.y;
  r[g * 12 + 4] = m.x + m.y;
  r[g * 12 + 5] = n.x + n.y;
  r[g * 12 + 6] = (a && b) ? 1.0 : 2.0;
  r[g * 12 + 7] = (a || b) ? 3.0 : 4.0;
  r[g * 12 + 8] = float(w.n);
  r[g * 12 + 9] = float(old.n);
}
