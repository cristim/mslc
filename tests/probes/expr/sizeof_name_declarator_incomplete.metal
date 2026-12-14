// EXPECT: valid
//
// In "float x[sizeof(x)]" Apple sizes the x of the enclosing block (a float4, 16), because the new x is not in scope
// until its declarator ends. The parser has the name but no type for it yet, so the length waits for lowering, which
// folds it before the new x is bound: 16 floats, not the 4 a type recorded early would give.
kernel void sizeof_name_declarator_incomplete(device float *out [[buffer(0)]])
{
    float4 x = float4(1.0f);
    {
        float x[sizeof(x)];
        static_assert(sizeof(x) == 64, "the outer x");
        x[15] = 1.0f;
        out[0] = x[15];
    }
    out[1] = x.x;
}
