// EXPECT: error the attribute [[maybe_unused]] does not apply here
// After the bound it would be the type's, which takes none.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	uint a[2] [[maybe_unused]] = { 1, 2 }; o[0] = a[0];
}
