// RUN: grid=8 local=8 cases=3
// Constant static data members read at run time in every form: by the struct, a namespace, an alias, an object, an
// element and bare in member functions, of scalar, enum, vector, array and struct types, and from class templates.
// Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct P { float x; int y; };
constant int k = 99;
struct S {
	enum E { first = 71 };
	static constexpr constant int k = 7, twice = k * 2;
	static constexpr constant float f = 2.5f;
	static constexpr constant E e = first;
	static constexpr constant int3 v = int3(41, 43, 47);
	static constexpr constant int a[4] = { 51, 53, 57, 59 };
	static constexpr constant P p = { 61.0f, 67 };
	int field;
	int bare(int i) const { return k + twice * i + a[i & 3] + v.z + this->k + field; }
	int shadowed(int k) const { return k; }
};
namespace ns { struct T { static constant int k = 13; }; }
using Alias = S;
template <typename U, int N> struct W {
	static constexpr constant int size = 2 * N + 1;
	static constexpr constant int table[2] = { N, size };
	U w[size];
	int length(int i) const { return size * 100 + table[i & 1]; }
};
template <> struct W<int, 3> { static constexpr constant int size = 23; int w[2]; };
kernel void m(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]]) {
	int n = int(g);
	S s;
	s.field = n;
	S many[2];
	W<float, 3> a;
	a.w[n % S::k] = float(n);
	o[g * 4 + 0] = S::f * float(n) + S::p.x + Alias::f + s.f;
	o[g * 4 + 1] = float(sizeof(S) * 1000 + sizeof(a));
	o[g * 4 + 2] = a.w[n % a.size];
	o[g * 4 + 3] = float3(S::v).y + float(many[1].p.y);
	oi[g * 8 + 0] = s.bare(n) + s.shadowed(n);
	oi[g * 8 + 1] = S::a[n & 3] + s.a[(n + 1) & 3];
	oi[g * 8 + 2] = S::v[n % 3] + ns::T::k + k;
	oi[g * 8 + 3] = S::e + S::p.y + many[n & 1].k;
	oi[g * 8 + 4] = a.length(n) + W<float, 5>::table[n & 1];
	oi[g * 8 + 5] = W<int, 3>::size + W<float, 3>::size;
	switch (n) {
	case S::k: oi[g * 8 + 6] = 1; break;
	case Alias::twice - 9: oi[g * 8 + 6] = 2; break;
	default: oi[g * 8 + 6] = 3; break;
	}
	oi[g * 8 + 7] = s.twice;
}
