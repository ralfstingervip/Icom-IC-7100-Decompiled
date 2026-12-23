// Function: sub_80314EE @ 0x080314EE
__int64 __fastcall sub_80314EE(unsigned int a1)
{
  unsigned __int8 v1; // r0
  unsigned __int8 v2; // r2
  __int64 v4; // [sp+0h] [bp-10h]

  v1 = sub_8030754(a1, word_8031574, word_803157C, 3, 1, 1);
  if ( v1 != (unsigned __int8)byte_20001FAE )
  {
    if ( v1 < 0x2Fu )
      v2 = v1;
    else
      v2 = v1 + 18;
    LOBYTE(v4) = dword_4001140C;
    BYTE1(v4) = v2;
    dword_4001140C = (unsigned __int16)v4;
    dword_40011410 = 64;
    dword_40011414 = 8;
    byte_20001FAE = v1;
  }
  return v4;
}

