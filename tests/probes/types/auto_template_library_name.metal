// EXPECT: valid
// DISASM: OpFunctionCall
//
// A template named as a library function, with no "using namespace metal": the name finds the template alone (C++17
// [basic.lookup.unqual]; a vector type has no associated namespace), so the auto takes its packed result, 12 bytes.
// Not measured on Apple.
template <typename T> packed_float3 normalize(T a) { return packed_float3(1.0f); }

kernel void auto_template_library_name(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float3 v = float3(1.0f, 2.0f, 3.0f);
    auto n = normalize(v);
    static_assert(sizeof(n) == 12, "the template");
    out[i] = n.x;
}
