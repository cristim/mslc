// EXPECT: error "nullptr" is a keyword
// C++17 [lex.key]: nullptr is a keyword.
uint h(uint nullptr) { return nullptr; }
kernel void null_pointer_declared_parameter_rejected(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h(g);
}
