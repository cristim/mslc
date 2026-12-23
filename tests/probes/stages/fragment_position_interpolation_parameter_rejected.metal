// EXPECT: error the attribute [[center_no_perspective]] applies to a struct member only
// Unmeasured on Apple: only data members are known to take interpolation attributes.
fragment float4 f(float4 p [[position, center_no_perspective]]) { return p; }
