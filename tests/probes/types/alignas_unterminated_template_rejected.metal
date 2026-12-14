// EXPECT: error expected ) to close alignas
//
// The same on a class template head. Apple: "expected ')'".
template <typename T> struct alignas(16