// EXPECT: error the argument of [[deprecated]] has to be a string literal
// C++17 [dcl.attr.deprecated]/1.
#include <metal_stdlib>
using namespace metal;

[[deprecated(1)]] uint h() { return 1; }
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = h();
}
