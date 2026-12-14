// EXPECT: error sizeof of this expression is not lowered
//
// any, all, select, transpose, determinant, as_type and the simd_ and quad_ functions are library names too: for a
// bool Apple chooses metal::any, a bool, not this template's half (sizeof is 1). The size is refused rather than
// read from the template.
template <typename T> half any(T a) { return 1.0h; }

kernel void sizeof_template_call_library_any_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool b = i > 1u;
    static_assert(sizeof(any(b)) == 1, "the library's any");
    out[i] = b ? 1.0f : 0.0f;
}
