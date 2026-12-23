// Function: sub_8030E08 @ 0x08030E08
__int16 *sub_8030E08()
{
  __int16 *v0; // r4
  __int16 *result; // r0

  word_20001F6E = 255;
  word_20001F70 = 255;
  byte_20001FBB = 0;
  byte_20001FBC = 0;
  byte_20001F94 &= ~1u;
  byte_20001F6C = 0;
  v0 = &word_80BF800;
  if ( sub_80310E4(&unk_80BF810, "SX3393 V0.50-000", 16) )
    v0 = &word_80310CC;
  word_20001F98 = v0[4];
  word_20001F9A = *v0;
  word_20001F9C = v0[6];
  word_20001F9E = v0[2];
  word_20001FA4 = v0[7];
  word_20001FA6 = v0[5];
  result = &word_20001FA0;
  word_20001FA0 = v0[3];
  word_20001FA2 = v0[1];
  return result;
}

