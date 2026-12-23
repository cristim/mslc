// EXPECT: error more than one constructor
// mslc does not rank two constructors to deduce.
template <typename T> struct Y { T a; Y(T x) : a(x) {} Y(T x, T y = T(0)) : a(y) {} };
kernel void ctad_two_constructors_rejected(device float *out [[buffer(0)]]) {
	Y y(1u); out[0] = y.a;
}
