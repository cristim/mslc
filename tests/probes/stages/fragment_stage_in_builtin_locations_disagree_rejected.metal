// EXPECT: error gives their fields Locations by declaration order
// The built-in fields take no Location and must not hide that b and a are swapped.
struct V { float4 p [[position]]; float a; float b; };
struct F { bool front [[front_facing]]; float b; uint m [[sample_mask]]; float a; };
vertex V v() { V o; o.p = float4(0.0); o.a = 1.0; o.b = 2.0; return o; }
fragment float4 f(F i [[stage_in]]) { return float4(i.a, i.b, float(i.m), i.front ? 1.0 : 0.0); }
