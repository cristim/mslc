// EXPECT: valid; a point_coord parameter is a local copy: writable, and passable to a thread reference
void bump(thread float2& q) { q += float2(1.0); }
fragment float4 f(float2 p [[point_coord]]) { p.x *= 2.0; bump(p); return float4(p, 0.0, 1.0); }
