// RUN: grid=16 local=8 cases=3
// Operator overloads that return different structs, chosen by the operand's type (float, int, a struct), as
// member and free functions, each result assigned to a variable of its type; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

struct V { float x; };
struct W { int n; };
V operator*(V a, float s) { return V{a.x * s}; }
W operator*(V a, int s) { return W{int(a.x) * s + 1000}; }
V operator*(V a, V b) { return V{a.x * b.x}; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  V a = V{float(g) + 1.0};
  V f = a * 2.5f;
  W i = a * 3;
  V vv = a * a;
  r[g * 12 + 0] = f.x;
  r[g * 12 + 1] = float(i.n);
  r[g * 12 + 3] = vv.x;
}
