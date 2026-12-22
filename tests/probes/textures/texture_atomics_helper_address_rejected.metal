// EXPECT: error or a helper's parameter given one by name
// A texture passed as &t is not found by the scan that chooses the image format, so the atomic is refused.
#include <metal_stdlib>
using namespace metal;
uint bump(thread texture2d<uint, access::read_write>* p) { return p->atomic_fetch_add(uint2(0u), 1u).x; }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]])
{ o[0] = bump(&t); }
