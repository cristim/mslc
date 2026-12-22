// EXPECT: valid; frag_normal Location 0, framebuffer_color is an input attachment, FrontFacing has no Location (MSL 5.7.1 example)
struct VertexOutput { float4 position [[position]]; float3 vertex_normal [[user(normal)]]; float2 texcoord [[user(texturecoord)]]; };
struct FragInput { float3 frag_normal [[user(normal)]]; float4 position [[position]]; float4 framebuffer_color [[color(0)]]; bool is_front_face [[front_facing]]; };
vertex VertexOutput my_vertex() { VertexOutput v; v.position = float4(0.0); v.vertex_normal = float3(1.0); v.texcoord = float2(0.0); return v; }
fragment float4 my_fragment(FragInput f [[stage_in]]) { return f.is_front_face ? float4(f.frag_normal, 1.0) : f.framebuffer_color; }
