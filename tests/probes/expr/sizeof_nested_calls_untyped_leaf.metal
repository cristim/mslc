// EXPECT: valid
// DISASM: OpStore
// Regression test: sizeofExpressionType must not walk call arguments twice per level (O(2^n)) when an unpacked call wraps an untyped leaf.
#include <metal_stdlib>
using namespace metal;
static uint3 f(uint3 x) { return x + 1u; }
kernel void sizeof_nested_calls_untyped_leaf(device uint *o [[buffer(0)]]) {
	packed_uint3 p = packed_uint3(1u, 2u, 3u);
	auto r = f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(p << 1u)))))))))))))))))))))))));
	o[0] = r.x;
}
