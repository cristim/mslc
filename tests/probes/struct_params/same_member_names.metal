// EXPECT: valid
// MSL specification 2.12.2: two nested structs with a member of one name. Each is bound on its own, and reflection
// calls both by the member's name, as Apple's does, never by the dotted path.
// REFLECT: "metal_index": 1, "descriptor": { "set": 0, "binding": 0 }, "member": 1, "param_index": 1, "name": "p"
// REFLECT: "metal_index": 2, "descriptor": { "set": 0, "binding": 0 }, "member": 2, "param_index": 2, "name": "p"
// REFLECT-NOT: "name": "b.
#include <metal_stdlib>
using namespace metal;
struct One { device float* p; };
struct Two { One x; One y; };

kernel void k(device float* o, Two b, uint g [[thread_position_in_grid]])
{
	o[g] = b.x.p[g] + b.y.p[g];
}
