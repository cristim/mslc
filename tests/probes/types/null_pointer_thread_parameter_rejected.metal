// EXPECT: error a null thread or threadgroup pointer is not lowered
// A thread pointer parameter takes a variable of the caller.
uint h(thread uint *p) { return 1; }
kernel void null_pointer_thread_parameter_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h(nullptr);
}
