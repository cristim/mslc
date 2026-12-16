// EXPECT: valid
//
// alignof and sizeof of a call to a function template: the type parameter is read from the argument's type and the
// result is the instance's return type, a struct's alignas included. The call is not evaluated, so a template that is
// declared and never defined can be measured (never). Every value was read from Apple.
struct T { float a; alignas(16) float b; };
struct alignas(32) W { float a; };
template <typename X> float f(X x) { return x; }
template <typename X> X tid(X x) { return x; }
template <typename X> vec<X, 4> wide(X x) { return vec<X, 4>(x); }
template <typename X, typename Y> Y second(X x, Y y) { return y; }
template <typename X> X same(X a, const X b) { return a; }
template <typename X> W never(X x);
template <typename X> float inside(X a) { static_assert(sizeof(tid(a)) == sizeof(X), "dependent"); return float(a); }

kernel void alignas_alignof_template_call(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    float x = 1.0f;
    const float k = 2.0f;
    char c = 1;
    float4 v = float4(1.0f);
    packed_float3 pk = packed_float3(1.0f);
    alignas(32) float al = 1.0f;
    static_assert(alignof(f(1.0f)) == 4 && sizeof(f(c)) == 4, "a result of its own type");
    static_assert(sizeof(tid(x)) == 4 && sizeof(tid(c)) == 1 && sizeof(tid(true)) == 1 && sizeof(tid(1.0h)) == 2, "scalars");
    static_assert(sizeof(tid(v)) == 16 && alignof(tid(v)) == 16 && sizeof(tid(v.xy)) == 8 && sizeof(tid(pk)) == 12, "vectors");
    static_assert(sizeof(tid(k)) == 4 && alignof(tid(al)) == 4 && sizeof(tid(c + c)) == 4, "a value, not the object");
    static_assert(sizeof(tid(t)) == 32 && alignof(tid(t)) == 16, "a struct");
    static_assert(sizeof(tid(t).b) == 4 && alignof(tid(t).b) == 16, "a member of the result");
    static_assert(sizeof(wide(c)) == 4 && sizeof(wide(x)) == 16, "vec<X, 4>");
    static_assert(sizeof(second(x, v)) == 16 && sizeof(second(1, c)) == 1, "the second parameter");
    static_assert(sizeof(same(x, k)) == 4 && sizeof(same(pk, pk)) == 12, "one type twice");
    static_assert(sizeof(tid(tid(c))) == 1 && sizeof(tid(c) + 1) == 4, "nested");
    static_assert(alignof(never(x)) == 32 && sizeof(never(x)) == 32 && alignof(never(x).a) == 4, "a struct result");
    out[i] = x + k + c + v.x + pk.x + al + t.a + inside(c) + inside(x);
}
