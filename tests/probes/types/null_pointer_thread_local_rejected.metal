// EXPECT: error a null thread or threadgroup pointer is not lowered
// A thread pointer local names its variable where it is declared.
kernel void null_pointer_thread_local_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    thread uint *p = nullptr;
}
