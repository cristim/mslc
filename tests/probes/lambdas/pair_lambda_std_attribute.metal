// EXPECT: valid
// Standard attributes on a lambda variable and its parameter (#538, #547).
// DISASM-MATCH: %uint_6
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) {
	[[maybe_unused]] auto f = [](uint at [[maybe_unused]]) { return 6u; };
	o[0] = f(1u);
}
