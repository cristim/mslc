// EXPECT: error on a parameter goes with [[position]]
// MSL 5.4: interpolation attributes belong on stage_in members.
fragment float4 f(bool p [[front_facing, center_no_perspective]]) { return float4(float(p)); }
