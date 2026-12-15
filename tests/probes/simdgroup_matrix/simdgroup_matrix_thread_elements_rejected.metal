// EXPECT: error thread_elements() is not lowered
// Apple accepts it: thread_elements() is the vec<T, 64> one thread holds, of which a 32-thread simdgroup fills two
// components per thread in a device order. Every thread holds the whole matrix here, so there is no such view.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m(2.0f);
	o[0] = m.thread_elements()[0];
}
