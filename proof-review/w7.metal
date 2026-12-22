// EXPECT valid: two flagged parameters after an unflagged one; the call of two passes %uint_33 then %uint_34, and put gets the matching parameter
#include <metal_stdlib>
using namespace metal;
thread texture2d<float, access::write>& same(thread texture2d<float, access::write>& t) { return t; }
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
void two(texture2d<float, access::read> s, texture2d<float, access::write> d, texture2d<float, access::write> e, uint2 p, float k = 2.0) {
  thread texture2d<float, access::write>* q = &d;
  put(*q, p);
  put(same(e), p);
  e.write(s.read(p) * k, p);
}
kernel void k(texture2d<float, access::read> s [[texture(0)]], texture2d<float, access::write> d [[texture(33)]],
              texture2d<float, access::write> e [[texture(34)]], uint2 p [[thread_position_in_grid]]) { two(s, d, e, p); }
