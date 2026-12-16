// EXPECT: error static assertion failed: packed through a reference
//
// Negative control for auto_reference_packed: the reference names a packed_float3, 12 bytes, so an array of
// sizeof(h) floats is 48 bytes, not the 64 a float3 would give. Apple: "static assertion failed due to requirement
// 'sizeof (b) == 64'".
struct P { packed_float3 p; float3 v; };

kernel void auto_reference_packed_static_assert_failed_rejected(device float *out [[buffer(0)]],
    uint i [[thread_position_in_grid]])
{
    P s;
    s.p = packed_float3(1.0f);
    thread auto &h = s.p;
    float b[sizeof(h)];
    static_assert(sizeof(b) == 64, "packed through a reference");
    b[0] = h.x;
    out[i] = b[0];
}
