// EXPECT: error cannot be assigned nullptr or 0
// A thread pointer local names one array.
kernel void null_pointer_thread_assign_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 1, 2 };
    thread uint *p = a;
    p = nullptr;
}
