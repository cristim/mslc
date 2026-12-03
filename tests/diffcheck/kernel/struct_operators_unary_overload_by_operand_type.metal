// RUN: grid=16 local=8 cases=3
// Unary operator overloads that return different structs, chosen by the operand's struct; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct V { float x; };
struct W { int n; };
V operator-(V a) { return V{-a.x}; }
W operator-(W a) { return W{-a.n - 100}; }
struct M { float x; M operator-() const { return M{x * 3.0}; } float operator~() const { return x; } };

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  V a = V{float(g) + 1.0};
  V n1 = -a;
  W n2 = -W{int(g)};
  M m = M{float(g)};
  M n3 = -m;
  r[g * 4 + 0] = n1.x;
  r[g * 4 + 1] = float(n2.n);
  r[g * 4 + 2] = n3.x + ~m;
}
