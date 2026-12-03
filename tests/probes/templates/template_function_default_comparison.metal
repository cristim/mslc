// EXPECT: valid
// Refs #460: a "<" inside a default is a comparison, not template arguments, while the signature is read to deduce.
#include <metal_stdlib>
using namespace metal;
template<typename T> T f(T a,bool b=1<2,T c=T(1)){return b?a+c:a;}
kernel void k(device float*o [[buffer(0)]]){o[0]=f(1.0f);}
constant int N = 2;
template<typename T> T f2(T x, bool b = N < 3) { return b ? x : T(0); }
template<typename T, typename U> T h2(T x, bool b = (1 > 0), U u = U(1)) { return b ? x + T(u) : x; }
kernel void k2(device int* o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[i] = f2(int(i)) + h2(int(i), true, 2.5f); }
