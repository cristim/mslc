// EXPECT: error has no [[color(n)]] (one numbered and one plain colour field)
struct O { float4 a [[color(1)]]; float4 b; };
fragment O f() { O o; o.a = float4(0.0); o.b = float4(1.0); return o; }
