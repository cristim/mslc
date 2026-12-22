// EXPECT: valid
// Refs #579: a template parameter default means what it meant where it was written (clang++: 1001, 1002, 1003).
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 1002
// DISASM: OpConstant %uint 1003
#include <metal_stdlib>
using namespace metal;
struct S { uint outer; };
constant uint K = 1003;
namespace N {
template <typename T = S> uint f();
template <uint M = K> uint h();
struct S { uint inner; };
constant uint K = 9;
template <typename T> uint f() { T t = {1001u}; return t.outer; }
template <uint M> uint h() { return uint(M); }
template <typename T> uint later() { T t = {1002u}; return t.inner; }
template <typename T = S> uint later();
}
kernel void template_redecl_default_read_where_written_valid(device uint *o [[buffer(0)]]) {
	o[0] = N::f();
	o[1] = N::later();
	o[2] = N::h();
}
