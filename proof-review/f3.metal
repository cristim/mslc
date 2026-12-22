// EXPECT: valid; x is Location 0 (user(locn0)), a Location 1 on both sides, built-ins between them take none
struct V { float4 p [[position]]; float a; float x [[user(locn0)]]; };
struct F { uint prim [[primitive_id]]; float a; float2 pc [[point_coord]]; float x [[user(locn0)]]; uint s [[sample_id]]; };
vertex V v() { V o; o.p = float4(0.0); o.a = 1.0; o.x = 2.0; return o; }
fragment float4 f(F i [[stage_in]]) { return float4(i.a, i.x, i.pc.x, float(i.prim + i.s)); }
