// EXPECT valid: a run-time element of an array in a helper, handed on; null test on a run-time element
#include <metal_stdlib>
using namespace metal;
void put(texture2d<half, access::write> t, uint2 p) { t.write(half4(0.5), p); }
bool gone(array<texture2d<float>, 3> t, uint i) { return is_null_texture(t[i]) || is_null_texture(t[2]); }
void all(array<texture2d<half, access::write>, 4> t, uint2 p) { for (uint i = 0; i < 4; ++i) put(t[i], p); }
kernel void k(array<texture2d<half, access::write>, 4> w [[texture(30)]], array<texture2d<float>, 3> r [[texture(62)]],
              uint2 p [[thread_position_in_grid]]) { if (!gone(r, p.x % 3)) all(w, p); }
