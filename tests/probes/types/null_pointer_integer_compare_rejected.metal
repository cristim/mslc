// EXPECT: error a pointer is compared with another pointer
// C++17 [expr.eq]: 1 is no null pointer constant.
kernel void null_pointer_integer_compare_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = c == 1;
}
