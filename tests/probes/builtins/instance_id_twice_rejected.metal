// EXPECT: error repeats [[instance_id]]
vertex float4 v(uint a [[instance_id]], uint b [[instance_id]]) {
  return float4(float(a + b));
}
