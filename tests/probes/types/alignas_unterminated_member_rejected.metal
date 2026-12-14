// EXPECT: error expected ) to close alignas
//
// The same on a member of a struct. Apple: "expected ')'".
struct S {
    alignas(16