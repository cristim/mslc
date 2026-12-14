// EXPECT: valid
//
// With explicit template arguments the parameters have their types, the arguments convert to them, and the result is
// the instance's return type. Every value was read from Apple.
struct T { float a; alignas(16) float b; };
template <typename X> X tid(X x) { return x; }
template <typename R, typename X> R conv(X x) { return R(x); }
template <typename X, int N> X counted(X a) { return a; }
template <typename X, typename Y = int> Y other(X a) { return Y(0); }
template <int N = 3> char number(float a) { return 0; }

kernel void sizeof_template_call_explicit_arguments(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    float x = 1.0f;
    static_assert(sizeof(tid<float>(1)) == 4 && sizeof(tid<char>(1)) == 1 && sizeof(tid<int>(x)) == 4, "converted");
    static_assert(sizeof(tid<const float>(x)) == 4 && sizeof(tid<T>(t)) == 32, "const, struct");
    static_assert(sizeof(conv<char>(x)) == 1 && sizeof(conv<float4, float>(x)) == 16, "result named");
    static_assert(sizeof(counted<char, 2>(1)) == 1 && sizeof(other<float, char>(x)) == 1, "a constant, a default");
    static_assert(sizeof(number(x)) == 1 && sizeof(number<2>(x)) == 1, "a constant alone");
    out[i] = x + t.a;
}
