// MS-16: scoped enum to an int parameter
enum E : uchar { A = 1, B = 200 }; enum F : uchar { G = 3 }; enum S : short { N = -5 }; enum class C : uint { Z = 7 }; int f(int c) { return c; } kernel void k(device uint *o [[buffer(0)]]) { o[0] = f(C::Z); }
