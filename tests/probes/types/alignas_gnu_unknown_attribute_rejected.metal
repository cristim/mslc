// EXPECT: error the attribute "frobnicate" is not lowered
//
// Apple: "unknown attribute 'frobnicate' ignored", a warning. mslc cannot tell a name Apple does not know from the
// few hundred it does, many of which Apple refuses or gives a meaning here, so it drops only the names measured to
// have no effect (alignas_gnu_dropped_attributes) and refuses the rest.
struct S { float a __attribute__((frobnicate)); };
kernel void alignas_gnu_unknown_attribute_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S s = { 1 };
    out[i] = s.a;
}
