// EXPECT: valid
//
// Apple takes sizeof(s.a) as 16. A member is not a declared name the parser records, so the length waits for
// lowering, which types the member: 16 floats.
struct S { float4 a; float b; };

kernel void sizeof_name_member_array_length(device float *out [[buffer(0)]])
{
    S s;
    s.b = 1.0f;
    float a[sizeof(s.a)];
    static_assert(sizeof(a) == 64, "sixteen floats");
    a[15] = s.b;
    out[0] = a[15];
}
