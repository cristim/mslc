// EXPECT: valid
// Refs #532. A member type and a static member of a class template instance in a namespace, named inside function
// templates in and outside the namespace, also with an argument type declared after them.
#include <metal_stdlib>
using namespace metal;
namespace n {
template <typename T> struct Box { typedef int type; static constexpr constant int k = int(sizeof(T)); T v; };
template <typename T> int g() { typename Box<T>::type v = 5; return int(v); }
template <typename T> int h() { return Box<T>::k; }
}
template <typename T> int g2() { return n::Box<T>::k; }
struct Late { int a[3]; };
kernel void k(device int* o [[buffer(0)]]) {
	n::Box<float> b;
	b.v = 1;
	o[0] = n::g<float>() + int(b.v);
	o[1] = g2<half>() + n::h<int>();
	o[2] = n::Box<Late>::k;
	o[3] = n::h<Late>();
}
