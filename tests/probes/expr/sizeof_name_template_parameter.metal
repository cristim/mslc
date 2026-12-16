// EXPECT: valid
//
// Apple gives 4 for f(1.0f) and 2 for f(half(1)). A parameter of a template instance has no type the parser records,
// so an array length from its size waits for lowering, which reads the instance's parameter.
template <typename T> float f(T x)
{
    float a[sizeof(x)];
    static_assert(sizeof(a) == 4 * sizeof(T), "per instance");
    a[sizeof(x) - 1] = float(x);
    return a[sizeof(x) - 1];
}

kernel void sizeof_name_template_parameter(device float *out [[buffer(0)]])
{
    out[0] = f(1.0f) + f(half(1));
}
