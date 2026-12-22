// EXPECT: error call to "h" is ambiguous
// C++17 [over.ics.rank]: nullptr_t converts to each pointer type alike.
uint h(constant uint *p) { return 1; }
uint h(device uint *p) { return 2; }
kernel void null_pointer_overload_two_pointers_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h(nullptr);
}
