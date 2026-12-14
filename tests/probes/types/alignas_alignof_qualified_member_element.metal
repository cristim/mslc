// EXPECT: valid
//
// alignof and sizeof of an element of a member named by T::arr[i]: the element's type, not the array's alignas. Apple
// accepts it.
struct T { alignas(16) float arr[2]; float m[2][3]; };
static_assert(alignof(T::arr[1]) == 4 && sizeof(T::arr[1]) == 4 && alignof(T::arr) == 16, "element");
static_assert(sizeof(T::m[1]) == 12 && sizeof(T::m) == 24, "row");
kernel void alignas_alignof_qualified_member_element(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
