// EXPECT: error different types on input
// MSL 5.2.3.5: the only colour field is attachment 0, so it pairs with a [[color(0)]] read.
struct O { float4 c; };
fragment O f(int4 prev [[color(0)]]) { O o; o.c = float4(prev); return o; }
