// EXPECT: error is not an expression of an integer type that mslc reads from the declarations
//
// A waiting length has to have a type in the walk, and arithmetic with an enum variable has none. Apple accepts this
// (5 floats); mslc is deliberately stricter and says so.
enum E { e0, e1 };

kernel void array_length_sizeof_expression_untyped_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto x = 1.0f;
    const E e = e1;
    float a[sizeof(x) + e];
    out[i] = x;
}
