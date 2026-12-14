// EXPECT: valid
//
// alignof and sizeof of T::b name a member without an object, at file scope and in a body. Apple accepts it.
struct T { float a; alignas(16) float b; float4 c; float d[3]; };
static_assert(alignof(T::a) == 4 && alignof(T::b) == 16 && alignof(T::c) == 16, "file scope");
static_assert(sizeof(T::c) == 16 && sizeof(T::d) == 12 && alignof(T::d) == 4, "sizes");
kernel void alignas_alignof_qualified_member(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
