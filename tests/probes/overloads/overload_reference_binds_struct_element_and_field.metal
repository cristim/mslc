// EXPECT: valid
// DISASM: 1111
// DISASM-NOT: 2222
// An element of an array of structs, a field of a struct and an element of an array field are whole objects, so a
// mutable reference binds them when the call chooses among overloads, as it does a plain local. Apple accepts all.
#include <metal_stdlib>
using namespace metal;
struct S { float e[4]; };
struct T { S s; int n; S more[2]; };
inline void put(thread S& s, device float* p) { s.e[1] = p[0] + 1111.0f; }
inline void put(thread S& s, device half* p) { s.e[1] = float(p[0]) + 2222.0f; }
kernel void k(device float* a [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	S m[2];
	T t;
	put(m[1], a);
	put(t.s, a + 1);
	put(t.more[1], a + 2);
	a[i] = m[1].e[1] + t.s.e[1] + t.more[1].e[1];
}
