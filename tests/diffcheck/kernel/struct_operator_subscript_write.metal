// RUN: grid=16 local=8 cases=4
// Writes through a non-const "thread T& operator[](int) thread" on a thread local, compared with Apple by value:
// =, op=, ++, --, the value of an assignment, a read after the write, member chains, a callee body with a
// statement before its return, a side-effecting index, and the const/non-const pair chosen by the receiver.
#include <metal_stdlib>
using namespace metal;

struct S {
  float v[4];
  int touched;
  float operator[](int i) const thread { return v[i] + 100.0f; }
  thread float& operator[](int i) thread { touched += 1; return v[i]; }
};

struct Inner { float val; float other; };
struct Outer {
  Inner items[3];
  thread Inner& operator[](int i) thread { return items[i]; }
};

struct One {
  float m;
  thread float& operator[](int) thread { return m; }
};

int bump(thread int& c) { return c++; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  float f = float(g);
  S a = S{{1.0f + f, 2.0f, 3.0f, 4.0f}, 0};
  a[1] = 5.0f + f;
  a[2] += 2.0f * f;
  ++a[3];
  a[0]++;
  float x = (a[0] = 3.0f + f);
  --a[3];
  r[g * 16 + 0] = a[0];
  r[g * 16 + 1] = a[1];
  r[g * 16 + 2] = a[2];
  r[g * 16 + 3] = a[3] + x;
  r[g * 16 + 4] = float(a.touched);
  const S c = a;
  r[g * 16 + 5] = c[1];
  Outer o = Outer{{Inner{1.0f, 2.0f}, Inner{3.0f, 4.0f}, Inner{5.0f, 6.0f}}};
  o[1].val = 42.0f + f;
  o[2].other += f;
  r[g * 16 + 6] = o[1].val + o[0].val;
  r[g * 16 + 7] = o.items[2].other;
  One one = One{1.0f};
  one[7] = 9.0f + f;
  one[0] *= 2.0f;
  r[g * 16 + 8] = one.m;
  int cnt = 0;
  S b = S{{0.0f, 0.0f, 0.0f, 0.0f}, 0};
  b[bump(cnt) + 1] += float(cnt) + 10.0f;
  b[bump(cnt)] = float(cnt) * 3.0f;
  r[g * 16 + 9] = b.v[1] * 100.0f + b.v[0] * 10.0f + float(cnt);
  r[g * 16 + 10] = float(b.touched);
}
