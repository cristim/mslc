// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: a typedef, an alias and an unnamed enum in a struct body are named S::C, S::F and S::kLength, and
// bare inside the struct; a class template instance has them too, through typename or without it.
#include <metal_stdlib>
using namespace metal;
struct S {
	typedef float C;
	using F = float4;
	enum { kLength = 3 };
	C v;
	float get() const { return v + float(kLength); }
};
template <typename T> struct Traits { typedef T Component; using Wide = float4; enum Mode { kLen = 4, kOther }; };
template <typename T, int N> struct Arr { T a[N]; };
template <typename T> struct Holder { typename Traits<T>::Component v; Arr<T, Traits<T>::kLen> arr; };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s; s.v = 1.0f;
	S::C c = 2.0f;
	S::F f = float4(c);
	typename Traits<float>::Wide w = float4(3.0f);
	Traits<float>::Component u = 4.0f;
	Holder<float> h; h.v = 5.0f; h.arr.a[Traits<float>::kLen - 1] = 6.0f;
	float local[S::kLength];
	local[S::kLength - 1] = 7.0f;
	out[i] = s.get() + f.y + w.x + u + h.v + h.arr.a[3] + local[2] + float(Traits<int>::kOther);
}
