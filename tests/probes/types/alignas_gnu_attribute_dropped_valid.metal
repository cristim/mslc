// EXPECT: valid
//
// unused, used, deprecated and visibility do not change a layout and are dropped, on a struct (before the name,
// after the body) and on a field, also next to aligned. Apple accepts them.
struct __attribute__((unused)) A { float a; };
struct B { float a; } __attribute__((used));
struct C { float a __attribute__((unused)); };
struct __attribute__((aligned(16), deprecated("old"))) D { float a; };
struct __attribute__((visibility("default"))) E { float a; };
static_assert(alignof(A) == 4 && alignof(B) == 4 && alignof(C) == 4 && alignof(D) == 16 && alignof(E) == 4, "layouts");
kernel void alignas_gnu_attribute_dropped_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
