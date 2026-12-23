// EXPECT: error nullptr as an argument to the function template
// nullptr_t is not lowered as a template argument type.
template <typename T> uint h(T p) { return 1; }
kernel void null_pointer_template_argument_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h(nullptr);
}
