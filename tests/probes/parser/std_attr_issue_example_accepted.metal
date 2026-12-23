// EXPECT: valid
// C++17 [dcl.attr]: the standard attributes change no result (cristim/mslc#547).
#include <metal_stdlib>
using namespace metal;

[[nodiscard]] uint h([[maybe_unused]] uint x) { return 1; }
struct [[deprecated]] A { [[maybe_unused]] uint a; uint b; };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	[[maybe_unused]] uint x = 1;
	o[g] = h(g);
}
