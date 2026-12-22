// EXPECT: valid
// Refs #560 (C++17 [dcl.typedef]/9; values from clang++ -std=c++17). A variable of a typedef'd unnamed enum and its
// enumerators are one type: a conditional of them keeps it, as an initialiser, a return value and an argument,
// and argument-dependent lookup finds the namespace.
// DISASM: OpConstant %uint 41
// DISASM: OpConstant %uint 43
// DISASM-NOT: OpConstant %uint 42
#include <metal_stdlib>
using namespace metal;
typedef enum { a = 1, b = 2 } Mode;
uint f(Mode m) { return 41u; }
uint f(int x) { return 42u; }
Mode pick(bool c, Mode m) { return c ? m : a; }
namespace N { typedef enum { p = 1, q = 2 } Kind; uint g(Kind k) { return 43u; } }
uint g(float x) { return 42u; }
kernel void k(device uint *o [[buffer(0)]]) {
	bool c = o[5] == 0u;
	Mode m = b;
	Mode r = c ? m : a;
	N::Kind kind = N::q;
	o[0] = f(c ? m : a);
	o[1] = uint(r) + uint(pick(c, m));
	o[2] = g(kind);
	o[3] = g(c ? kind : N::p);
	o[4] = g(N::p);
}
