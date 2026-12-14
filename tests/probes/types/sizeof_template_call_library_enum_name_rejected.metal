// EXPECT: error sizeof of this expression is not lowered
//
// An enum of the library, its enumerators and its constants are names metal declares too. Apple: "reference to
// 'memory_order' is ambiguous".
template <typename X> half memory_order(X a) { return 1.0h; }

kernel void sizeof_template_call_library_enum_name_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(memory_order(x)) == 2, "ambiguous");
    out[i] = x;
}
