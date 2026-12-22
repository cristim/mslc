// EXPECT: error is [[front_facing]], which has to be a bool
// MSL 5.2.3.4, Table 5.5.
fragment float4 f(uint p [[front_facing]]) { return float4(p); }
