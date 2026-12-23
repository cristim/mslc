// EXPECT: error the pointer "p" is used as a value, which is not lowered for an assignment to it
// The same for a threadgroup pointer, which took the false branch without a diagnostic.
kernel void pointer_assignment_threadgroup_rejected(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    threadgroup uint a[4];
    threadgroup uint *p = &a[0];
    o[g] = (p = &a[1]) ? 1 : 2;
}
