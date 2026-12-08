// EXPECT: error character constants in the #if expression are not supported
// Named: a multi-character constant is not read; a single character is (parser/lexer_char_literal).
#if 'ab' == 97
#endif
kernel void pp_if_character_constant_rejected(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
