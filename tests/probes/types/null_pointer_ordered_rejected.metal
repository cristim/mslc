// EXPECT: error a pointer is compared with another pointer
// C++17 [expr.rel]: a null pointer constant is not ordered with a pointer.
kernel void null_pointer_ordered_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = c > nullptr;
}
