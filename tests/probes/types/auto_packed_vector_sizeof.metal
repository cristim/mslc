// EXPECT: valid
//
// An auto local initialised with a packed vector is a packed vector: 12 bytes aligned to 4 for a packed_float3, where
// the float3 its value is takes 16. That holds through a copy, arithmetic, a conditional, a call to a function
// template and an assignment; a conversion to float3 and a swizzle are not packed. Every value was read from Apple.
template <typename X> X tid(X x) { return x; }

kernel void auto_packed_vector_sizeof(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    packed_float3 pk = packed_float3(1.0f, 2.0f, 3.0f);
    auto made = packed_float3(1.0f);
    auto copy = pk;
    auto sum = pk + pk;
    auto negated = -pk;
    auto chosen = c ? pk : pk;
    auto called = tid(pk);
    auto unpacked = float3(pk);
    auto part = pk.xy;
    static_assert(sizeof(made) == 12 && alignof(made) == 4 && sizeof(copy) == 12, "constructed, copied");
    static_assert(sizeof(sum) == 12 && sizeof(negated) == 12 && sizeof(chosen) == 12, "computed");
    static_assert(sizeof(called) == 12 && sizeof(made = float3(1.0f)) == 12, "called, assigned");
    static_assert(sizeof(unpacked) == 16 && sizeof(part) == 8, "not packed");
    out[i] = made.x + copy.y + sum.z + negated.x + chosen.y + called.z + unpacked.x + part.y;
}
