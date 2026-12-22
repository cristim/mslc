// EXPECT: error the function constant "v" has an initialiser
constant int2 v [[function_constant(0)]] = int2(1);
kernel void k(device int* out [[buffer(0)]]) { out[0] = v.x; }
