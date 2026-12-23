// EXPECT: error is not a form that names a buffer or one of its elements
// C++17 [conv.ptr]: a template parameter that is 0 is no null pointer constant.
template <int N> uint h(constant uint *p) { constant uint *q = N; return p == q; }
kernel void null_pointer_template_zero_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h<0>(c);
}
