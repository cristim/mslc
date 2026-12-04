// RUN: grid=16 local=8 cases=3 elems=512
// A user operator= (copy assignment, and one taking a float) is called for a = b; copy construction and a struct
// without a copy operator= keep the implicit copy; C++17 right-before-left sequencing (including prvalue LHS,
// by-value chaining, const operator=, constant-ref RHS, and compound +=), chained implicit copy, template RHS,
// and a template struct with operator= all match Apple by value.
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
  thread Seq& operator=(constant Seq& o) thread { x = x * 100.0f + o.x; return *this; }
  thread Seq& operator+=(const thread Seq& o) thread { x = x * 10.0f + o.x; return *this; }
};
struct ConstAssign {
  float x;
  float operator=(const thread ConstAssign& o) const thread { return x * 100.0f + o.x; }
};
struct FreeOp {
  float x;
};
thread FreeOp& operator+=(thread FreeOp& lhs, FreeOp rhs) {
  lhs.x = lhs.x * 10.0f + rhs.x;
  return lhs;
}
struct ValRhs {
  float x;
  thread ValRhs& operator=(ValRhs o) thread { x = x * 100.0f + o.x; return *this; }
};
template <typename Elem>
struct Box {
  Elem x;
  thread Box& operator=(const thread Box& o) thread { x = o.x + Elem(4); return *this; }
};

template <typename U>
U id(U x) {
  return x;
}

Seq mutateAndMake(thread Seq& s) {
  s.x = 7.0f;
  return Seq{2.0f};
}

Seq makeSeqMut(thread int& i) {
  ++i;
  return Seq{float(i * 10)};
}

ByVal makeV(int k) {
  return ByVal{float(k)};
}

kernel void k(device float* r [[buffer(0)]], constant Seq* cbuf [[buffer(1)]],
              device ValRhs* dbuf [[buffer(2)]], uint g [[thread_position_in_grid]]) {
  S a{1.0}; S b{float(g)}; S c{10.0};
  a = b;
  r[g * 32 + 0] = a.x;
  S d = b;
  r[g * 32 + 1] = d.x;
  r[g * 32 + 2] = (a = c).x;
  a = b = c;
  r[g * 32 + 3] = a.x;
  r[g * 32 + 4] = b.x;
  a = float(g) + 0.5f;
  r[g * 32 + 5] = a.x;
  F f{1.0}; F f2{float(g)};
  f = f2;
  r[g * 32 + 6] = f.x;
  f = 3.0f;
  r[g * 32 + 7] = f.x;
  T t{S{1.0}, 2.0};
  t.s = b;
  r[g * 32 + 8] = t.s.x;
  S arr[2] = {S{0.0}, S{0.0}};
  arr[g % 2] = c;
  r[g * 32 + 9] = arr[0].x + arr[1].x * 100.0;

  // By-value operator= chains on temporary and leaves v1 with v2's assignment.
  ByVal v1{1.0}, v2{float(g)}, v3{9.0};
  (v1 = v2) = v3;
  r[g * 32 + 10] = v1.x;

  // C++17 right-before-left sequencing on element and local assignment, plus self-assignment.
  Seq sarr[2] = {Seq{1.0}, Seq{2.0}};
  int i = 0;
  sarr[i] = Seq{float(++i) + float(g)};
  Seq sl{1.0};
  sl = mutateAndMake(sl);
  sl = sl;
  r[g * 32 + 11] = sarr[0].x * 1000.0f + sarr[1].x;
  r[g * 32 + 12] = sl.x;

  // Template struct operator=, plus for-step and comma.
  Box<float> b1{1.0}, b2{float(g)};
  b1 = b2;
  for (int j = 0; j < 2; ++j, a = S{float(j)}) { }
  r[g * 32 + 13] = b1.x + (a = S{float(g)}, a.x) * 100.0f;

  // Prvalue LHS and by-value chained LHS sequencing (RHS evaluated before LHS).
  int p = 0;
  float pr = (makeSeqMut(p) = Seq{float(p * 10 + 5)}).x;
  r[g * 32 + 14] = pr + float(p) * 1000.0f;

  ByVal bv1{1.0f};
  int ki = 1;
  ByVal bvOut = ((bv1 = makeV(++ki)) = makeV(ki));
  r[g * 32 + 15] = bvOut.x + bv1.x * 100.0f + float(ki) * 10000.0f;

  // const-qualified operator= sequencing, constant-ref RHS sequencing, compound +=, and LHS step.
  ConstAssign carr[2] = {ConstAssign{1.0f}, ConstAssign{2.0f}};
  int ci = 0;
  float cres = (carr[ci] = ConstAssign{float(++ci) + float(g)});
  r[g * 32 + 16] = cres + float(ci) * 1000.0f;

  Seq csarr[2] = {Seq{1.0f}, Seq{2.0f}};
  int csi = 0;
  csarr[csi] = cbuf[++csi];
  r[g * 32 + 17] = csarr[0].x;
  r[g * 32 + 18] = csarr[1].x;

  Seq ca[2] = {Seq{3.0f}, Seq{4.0f}};
  int cai = 0;
  ca[cai] += Seq{float(++cai) + float(g)};
  r[g * 32 + 19] = ca[0].x * 1000.0f + ca[1].x;

  Seq sa2[2] = {Seq{1.0f}, Seq{2.0f}};
  int sai = 0;
  sa2[++sai] = Seq{float(sai * 10 + g)};
  r[g * 32 + 20] = sa2[0].x * 1000.0f + sa2[1].x;

  // Chained implicit copy and template RHS on struct with only non-copy operator=(float).
  F f3{float(g) + 5.0f};
  f = f2 = f3;
  r[g * 32 + 21] = f.x + f2.x * 100.0f;

  F f4{1.0f}, f5{float(g) + 2.0f};
  f4 = id(f5);
  r[g * 32 + 22] = f4.x;
  f4 = id(float(g) + 3.0f);
  r[g * 32 + 23] = f4.x;

  // Free-function compound += RHS-before-LHS sequencing and device-buffer value RHS sequencing.
  FreeOp fa[2] = {FreeOp{1.0f}, FreeOp{2.0f}};
  int fai = 0;
  fa[fai] += FreeOp{float(++fai) + float(g)};
  r[g * 32 + 24] = fa[0].x * 1000.0f + fa[1].x;

  ValRhs va[2] = {ValRhs{1.0f}, ValRhs{2.0f}};
  int vai = 0;
  va[vai] = dbuf[++vai];
  r[g * 32 + 25] = va[0].x;
  r[g * 32 + 26] = va[1].x;
}
