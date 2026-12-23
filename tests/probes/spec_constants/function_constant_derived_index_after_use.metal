// EXPECT: valid
//
// A function constant indexed with in ordinary code first: the clamp of a computed constant that indexes with
// it afterwards still selects between operands of one type.
constant int n [[function_constant(0)]];
constant float tab[2] = { 1.0f, 4.0f };
constant float x = tab[n];
kernel void k(device float* out [[buffer(0)]]) { out[n] = 1.0f; out[3] = x; }
