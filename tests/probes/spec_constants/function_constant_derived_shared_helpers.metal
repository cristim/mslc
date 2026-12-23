// EXPECT: valid
// REFLECT: { "name": "s", "type": "float", "index": 0, "spec_id": 65536, "defined_spec_id": 131072 }
//
// One computed constant read in two helpers and the entry point, and one a default argument alone reads.
constant float s [[function_constant(0)]];
constant float t = s * 2.0f;
constant float u = t + 1.0f;
static float one(float x) { return x + t; }
static float two(float x = u) { return x + t; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = one(t) + two() + t; }
