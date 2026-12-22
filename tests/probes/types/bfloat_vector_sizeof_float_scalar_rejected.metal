// EXPECT: error sizeof of this expression is not lowered
// MSL 2.24, 3.1: a float does not convert to the element of a bfloat vector.
kernel void k(device uint* o [[buffer(0)]]) { bfloat3 b = {}; o[0] = sizeof(b * 1.0f); }
