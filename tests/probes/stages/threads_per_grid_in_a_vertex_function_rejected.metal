// EXPECT: error builtin "threads_per_grid" is not available in a vertex function
vertex float4 v(uint n [[threads_per_grid]])
{
    return float4(n);
}
