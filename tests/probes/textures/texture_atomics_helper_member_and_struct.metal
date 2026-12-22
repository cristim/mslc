// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpTypeImage %int 2D 0 0 0 2 R32i
// An atomic in a member function, and on a texture named by a member of a struct of texture pointers.
#include <metal_stdlib>
using namespace metal;
struct Env { thread texture2d<int, access::read_write>* t; };
struct S { uint by; uint go(texture2d<uint, access::read_write> t) { return t.atomic_fetch_add(uint2(0u), by).x; } };
int hit(thread Env& e) { return e.t->atomic_fetch_add(uint2(0u), 1).x; }
kernel void k(texture2d<uint, access::read_write> a [[texture(0)]], texture2d<int, access::read_write> b [[texture(1)]],
	device uint* o [[buffer(0)]])
{ S s { 2u }; Env e; e.t = &b; o[0] = s.go(a) + uint(hit(e)); }
