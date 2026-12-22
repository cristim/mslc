// EXPECT valid: auto helper that needs the index, reached from two entry points directly and through a helper, in a conditional and as a statement
#include <metal_stdlib>
using namespace metal;
auto put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); return p.x + 1u; }
uint wrap(texture2d<float, access::write> t, uint2 p) { return put(t, p) + 1u; }
kernel void a(texture2d<float, access::write> t [[texture(1)]], device uint* o [[buffer(0)]], uint2 p [[thread_position_in_grid]]) {
  o[0] = p.x > 3 ? put(t, p) : wrap(t, p);
  put(t, p);
}
kernel void b(texture2d<float, access::write> t [[texture(9)]], device uint* o [[buffer(0)]], uint2 p [[thread_position_in_grid]]) {
  o[0] = wrap(t, p);
}
