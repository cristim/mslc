// MS-39: front_facing of type uint //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
fragment float4 f(uint p [[front_facing]]) { return float4(p); }
