// EXPECT: error attribute 'index' requires attribute 'color'
struct O { float4 a [[index(0)]]; float4 b [[index(1)]]; };
fragment O f() { O o; o.a = float4(0.0); o.b = float4(1.0); return o; }
