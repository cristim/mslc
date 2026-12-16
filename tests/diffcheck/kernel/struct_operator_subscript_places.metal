// RUN: grid=16 local=8 cases=4
// What an overloaded "thread T& operator[](I) thread" refers to, used as a place and compared with Apple by value:
// the value of ++ and --, a reference local (const too) and a reference argument bound to it, a second operator[],
// a non-const member function and a user operator called on it, an element of a returned vector, a write on a
// temporary, overloads returning different types, a class template, and the right side of an assignment read
// before the left side's call. The callee counts its calls, so a call made twice, or on a copy, shows.
#include <metal_stdlib>
using namespace metal;

struct S {
  float v[4];
  int touched;
  float operator[](int i) const thread { return v[i] + 100.0f; }
  thread float& operator[](int i) thread { touched += 1; return v[i]; }
};

struct Row {
  float c[2];
  int reads;
  float operator[](int j) const thread { return c[j] + 1000.0f; }
  thread float& operator[](int j) thread { reads += 1; return c[j]; }
  void scale(float k) { c[0] *= k; c[1] *= k; }
  float sum() const { return c[0] + c[1]; }
};
struct Grid {
  Row rows[2];
  int calls;
  Row operator[](int i) const thread { return rows[i]; }
  thread Row& operator[](int i) thread { calls += 1; return rows[i]; }
};

struct Vecs {
  float4 v[2];
  thread float4& operator[](int i) thread { return v[i]; }
};

struct Cell {
  float val;
  thread Cell& operator=(float x) thread { val = x; return *this; }
  void operator+=(float x) { val += x; }
  void operator++() { val += 1.0f; }
};
struct Cells {
  Cell items[2];
  int calls;
  thread Cell& operator[](int i) thread { calls += 1; return items[i]; }
};

struct Mixed {
  float v[4];
  thread float& operator[](int i) thread { return v[i]; }
  thread float4& operator[](uint2 i) thread { return w[i.x]; }
  float4 w[2];
};

template <typename T, int N> struct Arr {
  T v[N];
  T operator[](int i) const thread { return v[i]; }
  thread T& operator[](int i) thread { return v[i]; }
};

void twice(thread float& x) { x *= 2.0f; }
int bump(thread int& c) { return c++; }
S make(float f) { return S{{f, f + 1.0f, f + 2.0f, f + 3.0f}, 0}; }

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  float f = float(g);
  S a = S{{1.0f + f, 2.0f, 3.0f, 4.0f}, 0};
  float post = a[1]++;
  float pre = ++a[2];
  float down = a[3]-- - --a[0];
  r[g * 16 + 0] = post * 1000.0f + pre * 100.0f + down;
  r[g * 16 + 1] = a.v[0] + a.v[1] * 10.0f + a.v[2] * 100.0f + a.v[3] * 1000.0f;
  r[g * 16 + 2] = float(a.touched);

  thread float& x = a[1];
  x = 9.0f + f;
  x += 1.0f;
  twice(a[2]);
  twice(x);
  r[g * 16 + 3] = a.v[1] + a.v[2] * 100.0f + float(a.touched) * 10000.0f;

  int n = 0;
  float stepped = a[bump(n)]++ + float(n);
  r[g * 16 + 4] = stepped + a.v[0] * 10.0f + float(n) * 1000.0f;

  Grid m = Grid{{Row{{1.0f + f, 2.0f}, 0}, Row{{3.0f, 4.0f}, 0}}, 0};
  m[1][0] = 9.0f;
  m[0][1] += 5.0f + f;
  ++m[1][1];
  m[0].scale(2.0f);
  const Grid cm = m;
  r[g * 16 + 5] = m.rows[0].c[0] + m.rows[0].c[1] * 10.0f + m.rows[1].c[0] * 100.0f + m.rows[1].c[1] * 1000.0f;
  r[g * 16 + 6] = float(m.calls) + float(m.rows[0].reads) * 10.0f + float(m.rows[1].reads) * 100.0f;
  r[g * 16 + 7] = m[1][0] + cm[1][0] + m[1].sum();
  r[g * 16 + 8] = float(m.calls) + float(m.rows[1].reads) * 100.0f;

  Vecs w = Vecs{{float4(1.0f), float4(2.0f)}};
  w[1][3] = 5.0f + f;
  w[0].zw = float2(7.0f, 8.0f);
  w[1].x++;
  thread float4& col = w[0];
  col.x = f;
  r[g * 16 + 9] = w.v[1].w + w.v[0].z * 10.0f + w.v[0].w * 100.0f + w.v[1].x * 1000.0f + w.v[0].x * 0.5f;

  make(f)[1] = 9.0f;
  S{{1.0f, 2.0f, 3.0f, 4.0f}, 0}[2] += f;
  r[g * 16 + 10] = make(f)[1];

  Cells o = Cells{{Cell{1.0f}, Cell{2.0f}}, 0};
  o[0] = 4.0f + f;
  o[1] += 2.0f;
  ++o[1];
  r[g * 16 + 12] = o.items[0].val + o.items[1].val * 100.0f + float(o.calls) * 10000.0f;

  const thread float& seen = a[3];
  a[3] = 77.0f + f;
  r[g * 16 + 13] = seen;

  S q = S{{1.0f, 2.0f, 3.0f, 4.0f}, 0};
  q[1] = float(q.touched) + f;
  q[2] += float(q.touched);
  q[3] = q[2] + q[1];
  r[g * 16 + 14] = q.v[1] + q.v[2] * 10.0f + q.v[3] * 100.0f + float(q.touched) * 1000.0f;

  Mixed e = Mixed{{1.0f, 2.0f, 3.0f, 4.0f}, {float4(1.0f), float4(2.0f)}};
  thread float& ef = e[1];
  ef += 5.0f + f;
  e[uint2(1, 0)].y++;
  thread float4& ev = e[uint2(0, 0)];
  ev.z = 9.0f;
  r[g * 16 + 15] = e.v[1] + e.w[1].y * 10.0f + e.w[0].z * 100.0f;

  Arr<float, 4> t = Arr<float, 4>{{1.0f, 2.0f, 3.0f, 4.0f}};
  Arr<int, 2> u = Arr<int, 2>{{1, int(g)}};
  float tp = t[1]++ + ++t[2];
  u[0] <<= 2;
  thread int& ur = u[1];
  ur += 7;
  const Arr<float, 4> ct = t;
  r[g * 16 + 11] = tp + t.v[1] * 10.0f + ct[2] * 100.0f + float(u.v[0] + u.v[1]) * 1000.0f;
}
