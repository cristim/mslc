// EXPECT: error "nullptr" is a keyword
// C++17 [lex.key]: nullptr is a keyword.
kernel void null_pointer_declared_local_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    uint nullptr = 3;
    if (nullptr) o[g] = 1;
}
