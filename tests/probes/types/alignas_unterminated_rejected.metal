// EXPECT: error expected ) to close alignas
//
// A struct head that ends inside alignas( is reported as that, not as a missing body. Apple: "expected ')'".
struct alignas(16