// EXPECT: error larger than 4 GiB
//
// Sixteen elements of an alignas(2^28) struct are 4 GiB, which a SPIR-V offset or stride (32 bits) cannot
// hold. Apple compiles it; mslc keeps this loud refusal.
struct alignas(268435456) S { float a; };
struct T { S s[16]; };
kernel void alignas_max_array_overflow_rejected(device float *out [[buffer(0)]], device T *t [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = t[0].s[1].a;
}
