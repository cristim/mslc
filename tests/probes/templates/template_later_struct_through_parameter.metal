// EXPECT: valid
// DISASM-MATCH: OpConstant %(int|uint|ulong) 4242
// A struct declared after the template is reached through the parameter, a typedef of it, and a parameter or a local
// that has its name; an earlier struct of that name in an outer namespace stays the one the template means.
#include <metal_stdlib>
using namespace metal;
template <typename T> int a(T t) { T q = t; typedef T U; U r = q; return r.x + int(sizeof(U)); }
template <typename S> int b(S t) { S q = t; return q.x + int(sizeof(S)); }
template <typename T> int c(T t) { int S = 4242; S += t.x; return S; }
struct R { int x; int y; };
namespace N {
template <typename T> int d(T t) { static_assert(sizeof(R) == 8, "::R"); return t.x; }
struct R { int x; };
}
struct S { int x; };
kernel void k(device int *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
  S s = { int(i) }; N::R r = { 5 };
  o[0] = a(s); o[1] = b(s); o[2] = c(s); o[3] = N::d(r);
}
