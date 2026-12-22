// EXPECT: valid
// C++17 [basic.lookup.argdep]/2: an enumeration that is a member of a struct associates the
// namespace around the struct. The struct's static functions are not found by an unqualified call from outside it.
// DISASM-MATCH: OpConstant %int 2001
// DISASM-MATCH: OpConstant %int 2002
// DISASM-MATCH: OpConstant %int 2004
// DISASM-NOT: OpConstant %int 1001
#include <metal_stdlib>
using namespace metal;
struct S {
  enum K { a = 1 };
  static int f(K) { return 1001; }
  static int g(K) { return 2002; }
  static int inside() { return g(a); }
};
int f(int x) { return 2001; }
namespace N {
struct Outer {
  enum Mode { m = 2 };
};
int j(Outer::Mode i) { return 2004; }
}
kernel void k(device int *o [[buffer(0)]]) {
  o[0] = f(S::a);
  o[1] = S::inside();
  o[2] = j(N::Outer::m);
}
