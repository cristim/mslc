// RUN: grid=16 local=8 cases=4
// A reference argument beside a by-value argument that calls an overloaded operator[], compared with Apple by value:
// on another object, on the same object when the operator's body writes nothing (a member chain, a builtin, a
// helper, a conditional, a cast of an element read, a const member function) or writes only members the copied-in
// place does not lie in (a counter, in a loop, on an array element, on a member), and a writing operator on another
// object. Also a three-step chain past what the operator refers to, and the operator used inside a helper on a
// reference parameter, and a member function and a user operator= whose argument reads the same object.
#include <metal_stdlib>
using namespace metal;

struct Q {
  float v[4];
  float operator[](int i) const thread { return v[i] + 100.0f; }
  thread float& operator[](int i) thread { return v[i]; }
};
struct W {
  float v[4];
  thread float& operator[](int i) thread { v[1] += 10.0f; return v[i]; }
};
struct Leaf { float val; float other; };
struct Mid { Leaf in; float pad; };
struct Deep {
  Mid items[2];
  thread Mid& operator[](int i) thread { return items[i]; }
};

struct Cell {
  float val;
  thread Cell& operator=(float x) thread { val = x; return *this; }
  void add(float d) { val += d; }
};
struct Cells {
  Cell items[2];
  thread Cell& operator[](int i) thread { return items[i]; }
};

struct In { float v[4]; };
int wrap4(int i) { return i & 3; }
struct Pure {
  In in;
  float v[4];
  int off;
  int pick(int i) const { return (i + off) & 3; }
  thread float& operator[](int i) thread { return in.v[i]; }
  thread float& operator[](uint i) thread { return v[min(int(i), 3)]; }
  thread float& operator[](short i) thread { return v[wrap4(int(i))]; }
  thread float& operator[](int2 i) thread { return v[i.x > 1 ? 3 : 0]; }
  thread float& operator[](uint2 i) thread { return v[(int)in.v[i.x]]; }
  thread float& operator[](int3 i) thread { return v[pick(i.x)]; }
};

struct Counting {
  float v[4];
  int n;
  float x;
  thread float& operator[](int i) thread { n += 1; return v[i & 3]; }
  thread float& operator[](uint i) thread {
    int j = int(i);
    while (j > 3) { j -= 4; n++; }
    for (int t = 0; t < 2; ++t) { n += t; }
    if (j < 0) { return v[0]; }
    return v[j];
  }
};
struct Holder { Counting c; float y; };

void addTo(thread float& x, float y) { x += y; }
float inHelper(thread Q& s, int i) {
  thread float& x = s[i];
  x += 1.0f;
  s[2] = 7.0f;
  return s[i]++;
}

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  float f = float(g);
  Q q = Q{{1.0f + f, 2.0f, 3.0f, 4.0f}};
  float arr[4] = {1.0f, 2.0f, 3.0f, 4.0f + f};
  addTo(arr[2], q[3]);
  Q a = q;
  addTo(a.v[2], a[1]);
  addTo(arr[1], arr[2] + a[0]);
  addTo(a[1], a[2]);
  r[g * 8 + 0] = arr[2] + a.v[2] * 10.0f;
  r[g * 8 + 1] = arr[1] + a.v[1] * 10.0f;

  W w = W{{1.0f, 2.0f + f, 3.0f, 4.0f}};
  W u = w;
  addTo(w[1], u[2]);
  addTo(w.v[2], u[1]);
  r[g * 8 + 2] = w.v[1] + u.v[1] * 100.0f + w.v[2] * 10000.0f;

  Deep d = Deep{{Mid{Leaf{1.0f, 2.0f}, 0.0f}, Mid{Leaf{3.0f, 4.0f}, 0.0f}}};
  d[1].in.val = 42.0f + f;
  d[0].in.other += f;
  thread float& leaf = d[1].in.other;
  leaf *= 2.0f;
  r[g * 8 + 3] = d.items[1].in.val + d.items[0].in.other * 100.0f + d.items[1].in.other * 10000.0f;

  r[g * 8 + 4] = inHelper(q, 1) + q.v[1] * 10.0f + q.v[2] * 100.0f;

  Pure p = Pure{In{{1.0f, 2.0f, 3.0f, 0.0f}}, {5.0f, 6.0f + f, 7.0f, 8.0f}, 1};
  addTo(p.v[1], p[1]);
  addTo(p.in.v[2], p[3]);
  addTo(p.v[0], p[9u]);
  addTo(p.v[2], p[short(6)]);
  addTo(p.v[3], p[int2(2, 0)]);
  addTo(p.in.v[1], p[uint2(1, 0)]);
  addTo(p.v[1], p[int3(2, 0, 0)]);
  addTo(p[uint2(0, 0)], p[2]);
  r[g * 8 + 6] = p.v[0] + p.v[1] * 10.0f + p.v[2] * 100.0f + p.v[3] * 1000.0f;
  r[g * 8 + 7] = p.in.v[0] + p.in.v[1] * 10.0f + p.in.v[2] * 100.0f + p.in.v[3] * 1000.0f;

  Counting c = Counting{{1.0f, 2.0f + f, 3.0f, 4.0f}, 0, 9.0f};
  addTo(c.v[1], c[2]);
  addTo(c.x, c[9u]);
  Counting cs[2] = {c, c};
  addTo(cs[1].v[0], cs[1][3]);
  Holder h = Holder{c, 5.0f};
  addTo(h.y, h.c[1]);
  r[g * 8 + 5] = c.v[1] + c.x * 100.0f + float(c.n) * 10000.0f + cs[1].v[0] * 0.01f + float(cs[1].n + h.c.n) * 0.0001f + h.y;

  Cells o = Cells{{Cell{1.0f + f}, Cell{2.0f}}};
  o[1].add(o[0].val);
  o[0] = o[1].val;
  r[g * 8 + 4] += (o.items[0].val + o.items[1].val * 100.0f) * 1000.0f;
}
