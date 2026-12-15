// EXPECT: valid
// The diagonal constructor (explicit, converting its argument), the zero value M() and M{}, a const, auto and typedef
// matrix, and make_filled_simdgroup_matrix with both spellings of the size.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	typedef simdgroup_float8x8 M;
	M d(a[0]);
	const simdgroup_float8x8 two(2);
	simdgroup_float8x8 z = simdgroup_float8x8(), e{};
	auto copy = two;
	simdgroup_float8x8 f = make_filled_simdgroup_matrix<float, 8, 8>(a[1]);
	simdgroup_store(d, o);
	simdgroup_store(copy, o + 64);
	simdgroup_store(z, o + 128);
	simdgroup_store(e, o + 192);
	simdgroup_store(f, o + 256);
	simdgroup_store(make_filled_simdgroup_matrix<float, 8>(3), o + 320);
	simdgroup_store(simdgroup_float8x8(1.0f), o + 384);
}
