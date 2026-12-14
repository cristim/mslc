// EXPECT: valid
//
// An ignored alignas is not below the natural alignment: a type with natural alignment 4 and an ignored
// alignas(2^29) is accepted, as in Apple.
struct S { float4 v; alignas(536870912) float w; };
static_assert(alignof(S) == 16, "align");
kernel void alignas_ignored_does_not_underalign_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S s;
    s.v = float4(1.0f);
    s.w = 2.0f;
    out[i] = s.w;
}
