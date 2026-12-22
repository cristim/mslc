// EXPECT: valid
// Variable templates (C++17 [temp.pre], MSL 1.5): an instance is the constant of its initialiser with the
// parameters bound. Every value and size is clang++ -std=c++17's for the same code.
template <typename T> constant constexpr T two = T(2);
template <typename T> constant constexpr T four = two<T> + two<T>;
template <int N> constant constexpr int square = N * N;
template <bool B> constant constexpr bool flipped = !B;
template <typename T, int N = 3> constant constexpr T scaled{T(N)};
template <int N = 4> constant constexpr int dflt = N;
template <typename T> constant constexpr uint bytes = sizeof(T);
namespace math { template <typename T> constant constexpr T ten = T(10); }

template <int N> struct Buf { int v[N]; };
template <typename T> struct Holder { T items[two<T>]; };
template <typename T> uint dependent(T x) {
	T items[four<T>];
	static_assert(two<T> == 2, "in a function template");
	return uint(sizeof(items)) + uint(two<T>) + uint(x);
}

static_assert(two<uint> == 2u && two<int> + two<uchar> == 4, "values");
static_assert(four<int> == 4, "one in another");
static_assert(square<-3> == 9 && square<two<int>> == 4, "a constant parameter");
static_assert(flipped<false> && !flipped<true>, "a bool");
static_assert(scaled<uint> == 3 && scaled<int, 7> == 7, "a default");
static_assert(dflt<> == 4 && dflt<9> == 9, "all defaults");
static_assert(bytes<float4> == 16 && bytes<half> == 2, "sizeof the argument");
static_assert(math::ten<int> - 11 == -1, "in a namespace");
static_assert(sizeof(Buf<two<uint>>) == 8 && sizeof(Buf<square<3> >) == 36, "a template argument");
static_assert(sizeof(Holder<uint>) == 8, "a class template");

kernel void variable_template_values(device uint *out [[buffer(0)]], device float *f [[buffer(1)]]) {
	using namespace math;
	int a[two<uint>];
	int b[four<uchar>];
	static_assert(sizeof(a) == 8 && sizeof(b) == 16, "an array length");
	static_assert(sizeof(two<half>) == 2 && sizeof(two<float>) == 4 && sizeof(two<ushort>) == 2
		&& sizeof(two<float4>) == 16 && sizeof(ten<uint>) == 4, "the type");
	a[0] = two<int>;
	b[0] = square<two<int>>;
	out[0] = uint(a[0] + b[0]) + two<uint> + dependent(1u);
	f[0] = two<float> + float(two<half>) + two<float4>.x;
}
