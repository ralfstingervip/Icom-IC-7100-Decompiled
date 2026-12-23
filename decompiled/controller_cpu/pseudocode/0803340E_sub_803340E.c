// Function: sub_803340E @ 0x0803340E
int __fastcall sub_803340E(int a1)
{
  int v1; // r4

  v1 = a1;
  if ( !dword_20013440 && !word_20013444 && byte_20013447 == 1 )
    return sub_8040C3C(a1);
  sub_8040E8C(word_20013444 & 0xFE);
  return v1;
}

