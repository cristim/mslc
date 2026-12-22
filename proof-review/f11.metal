// EXPECT: valid; two fragment functions of one module each declare their own FrontFacing and Layer (no "repeats" error)
struct A { bool x [[front_facing]]; uint l [[render_target_array_index]]; };
struct B { uint l [[render_target_array_index]]; float2 pc [[point_coord]]; bool x [[front_facing]]; };
fragment float4 f(A i [[stage_in]]) { return float4(i.x ? 1.0 : 0.0, float(i.l), 0.0, 1.0); }
fragment float4 g(B i [[stage_in]], uint prim [[primitive_id]]) { return float4(i.pc, i.x ? 1.0 : 0.0, float(prim + i.l)); }
fragment float4 h(const bool x [[front_facing]], uchar l [[render_target_array_index]]) { return float4(x ? 1.0 : 0.0, float(l), 0.0, 1.0); }
