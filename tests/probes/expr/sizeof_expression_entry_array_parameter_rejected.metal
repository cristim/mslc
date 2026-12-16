// EXPECT: error sizeof of this expression is not lowered
//
// An entry point's "float in[]" decays to a pointer in Apple, 8 bytes. mslc binds it as its element, so the size it
// would read is the 4 of one float (a static_assert of 4 used to pass here); it refuses the size instead. Apple
// accepts this; mslc is deliberately stricter and says so.
kernel void sizeof_expression_entry_array_parameter_rejected(device float in[], device float *out [[buffer(1)]])
{
    static_assert(sizeof(in) == 8, "a pointer");
    out[0] = 1.0f;
}
