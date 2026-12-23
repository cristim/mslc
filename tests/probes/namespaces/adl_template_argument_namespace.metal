// EXPECT: valid
// Refs #561 (C++17 [basic.lookup.argdep]/2; values from clang++ -std=c++17). A class template instance associates
// the namespaces of its type arguments: nested instances, a second argument and the element of a
// metal::array included. A value argument adds nothing, so last is the template.
// DISASM: OpConstant %uint 41
// DISASM: OpConstant %uint 42
// DISASM: OpConstant %uint 44
// DISASM: OpConstant %uint 45
// DISASM: OpConstant %uint 51
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T v; };
template <typename A, typename B> struct Pair { A a; B b; };
template <int N> struct Sized { uint v; };
namespace N { struct T { uint x; }; uint f(Box<T> b) { return 41u; } uint f(Box<Box<T> > b) { return 42u; } }
namespace M { struct U { uint x; }; uint f(Pair<uint, U> p) { return 44u; } }
namespace L { struct W { uint x; }; uint g(array<Box<W>, 2> a) { return 45u; } }
namespace K { enum { n = 2 }; uint f(Sized<2> s) { return 46u; } }
template <typename T> uint f(T b) { return 51u; }
kernel void k(device uint *o [[buffer(0)]]) {
	Box<N::T> a; a.v.x = 1u;
	Box<Box<N::T> > b; b.v.v.x = 1u;
	Pair<uint, M::U> d; d.a = 1u; d.b.x = 1u;
	array<Box<L::W>, 2> e; e[0].v.x = 1u; e[1].v.x = 1u;
	Sized<K::n> s; s.v = 1u;
	o[0] = f(a);
	o[1] = f(b);
	o[2] = f(d);
	o[3] = g(e);
	o[4] = f(s);
}
