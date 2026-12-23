// EXPECT: error has [[front_facing]], which is not valid on a vertex output
struct V { float4 p [[position]]; bool x [[front_facing]]; }; vertex V v() { V o; return o; }
