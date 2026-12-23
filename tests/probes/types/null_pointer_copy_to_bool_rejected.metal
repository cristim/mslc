// EXPECT: error nullptr is used as a value
// C++17 [conv.bool]: nullptr_t converts to bool in direct-initialisation only.
kernel void null_pointer_copy_to_bool_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    bool b = nullptr;
    o[g] = b;
}
