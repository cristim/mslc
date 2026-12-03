#include <metal_stdlib>
using namespace metal;
template<typename T> T f(T a,bool b=1<2,T c=T(1)){return b?a+c:a;}
kernel void k(device float*o [[buffer(0)]]){o[0]=f(1.0f);}
