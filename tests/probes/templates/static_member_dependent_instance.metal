// EXPECT: valid
// "Box<T>::k" with a dependent T, where T is declared after the function template and the instance is the first one;
// and "T::k" in a member function and a later static member of a class template written before T.
// DISASM-MATCH: OpReturnValue %int_23(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_29(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_58(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { static constexpr constant int k = int(sizeof(T)) + 19; };
template <typename T> int boxed() { return Box<T>::k; }
template <typename T> struct Reads {
	static constexpr constant int twice = T::k * 2;
	int one() const { return T::k; }
	int two() const { return twice; }
};
struct After { static constexpr constant int k = 29; int x; };
kernel void m(device int* o [[buffer(0)]]) {
	Reads<After> r;
	o[0] = boxed<After>() + r.one() + r.two();
}
