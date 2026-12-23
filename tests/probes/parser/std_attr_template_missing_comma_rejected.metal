// EXPECT: error expected , or ] after the attribute [[maybe_unused]]
// A prototype nobody reads again still needs the comma.
#include <metal_stdlib>
using namespace metal;

template <typename T> [[maybe_unused bufer(1)]] T h(T x);
template <typename T> T h(T x) { return x; }
kernel void k(device uint *o [[buffer(0)]]) {
	o[1] = h(o[2]);
	o[0] = 1;
}
