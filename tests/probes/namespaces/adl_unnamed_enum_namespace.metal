// EXPECT: valid
// Refs #560 (C++17 [basic.lookup.argdep]/2; values from clang++ -std=c++17). An unnamed enumeration associates
// the namespace it is declared in, also as the member of a struct. A conditional of
// two different ones is an int and associates nothing, so mixed is the file-scope f.
// DISASM: OpConstant %uint 41
// DISASM: OpConstant %uint 42
// DISASM: OpConstant %uint 44
// DISASM: OpConstant %uint 51
#include <metal_stdlib>
using namespace metal;
namespace N { enum { a = 1 }; enum { b = 2 }; uint f(int x) { return 41u; } }
namespace M { struct S { enum { m = 1 }; }; uint f(int x) { return 42u; } }
namespace L { enum { l = 1 }; uint h(int x) { return 44u; } }
uint f(float x) { return 51u; }
uint h(float x) { return 53u; }
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = f(N::a);
	o[1] = f(M::S::m);
	o[2] = h(o[5] != 0u ? L::l : L::l);
	o[3] = f(o[5] != 0u ? N::a : N::b);
}
