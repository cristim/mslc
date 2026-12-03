// RUN: grid=16 local=8 cases=3
// Binary operator overloads on structs: member and free functions, chained, as arguments, as conditions, inside a
// helper and a namespace (found by argument-dependent lookup); compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct Cx {
  float re, im;
  Cx operator+(Cx o) const { return Cx{re + o.re, im + o.im}; }
  Cx operator-(Cx o) const { return Cx{re - o.re, im - o.im}; }
  Cx operator*(Cx o) const { return Cx{re * o.re - im * o.im, re * o.im + im * o.re}; }
  bool operator==(Cx o) const { return re == o.re && im == o.im; }
  bool operator<(Cx o) const { return re * re + im * im < o.re * o.re + o.im * o.im; }
};
Cx operator*(float s, Cx v) { return Cx{s * v.re, s * v.im}; }
Cx operator/(Cx a, float s) { return Cx{a.re / s, a.im / s}; }

namespace shade {
  struct Pair { int a, b; };
  Pair operator%(Pair p, int m) { return Pair{p.a % m, p.b % m}; }
  Pair operator<<(Pair p, int s) { return Pair{p.a << s, p.b << s}; }
  Pair operator^(Pair p, Pair q) { return Pair{p.a ^ q.a, p.b ^ q.b}; }
}

float norm2(Cx c) { return (c * c).re + (c + c).im; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  Cx a = Cx{float(g) + 1.0, 2.0};
  Cx b = Cx{0.5, float(g) - 3.0};
  Cx c = a + b * a - b;
  auto d = 2.0 * c + a / 4.0;
  shade::Pair p = shade::Pair{int(g) + 7, int(g) * 3};
  shade::Pair q = (p << 2) % 5;
  shade::Pair x = q ^ p;
  r[g * 8 + 0] = c.re;
  r[g * 8 + 1] = c.im;
  r[g * 8 + 2] = d.re + d.im;
  r[g * 8 + 3] = (a == b ? 1.0 : 0.0) + (a == a ? 10.0 : 0.0);
  r[g * 8 + 4] = (a < b) ? 100.0 : 200.0;
  r[g * 8 + 5] = norm2(a - b);
  r[g * 8 + 6] = float(q.a * 100 + q.b);
  r[g * 8 + 7] = float(x.a * 1000 + x.b);
}
