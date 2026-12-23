// Function: sub_80450E4 @ 0x080450E4
int sub_80450E4()
{
  int v0; // r4
  unsigned int v1; // r5
  int v2; // r2

  v0 = 0;
  if ( sub_8040E72() == 1 )
  {
    v1 = sub_8040E86();
    sub_8040E7C(0);
    if ( !v1 && !(_BYTE)dword_20013440 && !HIBYTE(dword_20013440) && !HIBYTE(word_20013444) && byte_20013447 == 1 )
      return sub_8040C3C(0, HIBYTE(word_20013444), v2);
  }
  return v0;
}

