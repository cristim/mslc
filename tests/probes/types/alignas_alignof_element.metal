// EXPECT: valid
//
// alignof of an array is its declared alignment, of an element the element type's. Apple: 32 and 4.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_element(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    alignas(32) float arr[4];
    static_assert(alignof(arr) == 32, "array");
    static_assert(alignof(arr[1]) == 4, "element");
    out[idx] = 1.0f;
}
