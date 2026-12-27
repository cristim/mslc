// EXPECT: valid
// The braces of a member struct and of its array member are both left out.
// DISASM-MATCH: OpCompositeConstruct %_arr_float_uint_2
struct PA { float a[2]; }; struct OA { PA p; float c; };
kernel void k(device float* out [[buffer(0)]]) { OA o{out[1],out[2],out[3]}; out[0]=o.p.a[1]+o.c; }
