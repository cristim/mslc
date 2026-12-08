// EXPECT: error repeats [[vertex_id]]
vertex float4 v(uint a [[vertex_id]], uint b [[vertex_id]]) {
  return float4(float(a + b));
}
