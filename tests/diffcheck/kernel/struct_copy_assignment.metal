// RUN: grid=16 local=8 cases=3
// A user operator= (copy assignment, and one taking a float) is called for a = b; copy construction and a struct
// without a copy operator= keep the implicit copy; C++17 right-before-left sequencing, by-value chaining,
// self-assignment, for-step/comma, and a template struct with operator= all match Apple by value.
#include <metal_stdlib>
using namespace metal;

struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0; return *this; }
  thread S& operator=(float v) thread { x = v * 2.0; return *this; }
};
struct F {
  float x;
  void operator=(float v) thread { x = v + 0.25; }
};
struct T { S s; float w; };
struct ByVal {
  float x;
  ByVal operator=(const thread ByVal& o) thread { x = o.x + 3.0; return *this; }
};
struct Seq {
  float x;
  thread Seq& operator=(const thread Seq& o) thread { x = x * 10.0f + o.x; return *this; }
};
template <typename Elem>
struct Box {
  Elem x;
  thread Box& operator=(const thread Box& o) thread { x = o.x + Elem(4); return *this; }
};

Seq mutateAndMake(thread Seq& s) {
  s.x = 7.0f;
  return Seq{2.0f};
}

kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  S a{1.0}; S b{float(g)}; S c{10.0};
  a = b;
  r[g * 16 + 0] = a.x;
  S d = b;
  r[g * 16 + 1] = d.x;
  r[g * 16 + 2] = (a = c).x;
  a = b = c;
  r[g * 16 + 3] = a.x;
  r[g * 16 + 4] = b.x;
  a = float(g) + 0.5f;
  r[g * 16 + 5] = a.x;
  F f{1.0}; F f2{float(g)};
  f = f2;
  r[g * 16 + 6] = f.x;
  f = 3.0f;
  r[g * 16 + 7] = f.x;
  T t{S{1.0}, 2.0};
  t.s = b;
  r[g * 16 + 8] = t.s.x;
  S arr[2] = {S{0.0}, S{0.0}};
  arr[g % 2] = c;
  r[g * 16 + 9] = arr[0].x + arr[1].x * 100.0;

  // By-value operator= chains on temporary and leaves v1 with v2's assignment.
  ByVal v1{1.0}, v2{float(g)}, v3{9.0};
  (v1 = v2) = v3;
  r[g * 16 + 10] = v1.x;

  // C++17 right-before-left sequencing on element and local assignment, plus self-assignment.
  Seq sarr[2] = {Seq{1.0}, Seq{2.0}};
  int i = 0;
  sarr[i] = Seq{float(++i) + float(g)};
  Seq sl{1.0};
  sl = mutateAndMake(sl);
  sl = sl;
  r[g * 16 + 11] = sarr[0].x * 1000.0f + sarr[1].x;
  r[g * 16 + 12] = sl.x;

  // Template struct operator=, plus for-step and comma.
  Box<float> b1{1.0}, b2{float(g)};
  b1 = b2;
  for (int j = 0; j < 2; ++j, a = S{float(j)}) { }
  r[g * 16 + 13] = b1.x + (a = S{float(g)}, a.x) * 100.0f;
}
