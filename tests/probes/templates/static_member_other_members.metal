// EXPECT: valid
// Refs #532. A class template with a member type: its static function and enumerator named through "Box<T>::" in
// function templates, in one instance after another, and its member type in a namespace.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { typedef int type; enum { e = 4 }; T v; static int f() { return 3; } };
template <typename T> int g() { return Box<T>::f(); }
template <typename T> int h() { return Box<T>::f() + 1; }
template <typename T> int i() { return Box<T>::e; }
namespace n {
template <typename T> struct Cell { typedef int type; T v; };
template <typename T> int g() { typename Cell<T>::type v = 5; return int(v); }
}
kernel void k(device int* o [[buffer(0)]]) {
	Box<float> b;
	b.v = 1;
	n::Cell<float> c;
	c.v = 1;
	o[0] = h<float>() + g<float>() + i<float>() + n::g<float>() + int(b.v + c.v);
}
