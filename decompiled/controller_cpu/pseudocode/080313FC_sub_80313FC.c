// Function: sub_80313FC @ 0x080313FC
__int64 __fastcall sub_80313FC(int a1, int a2, int a3, int a4)
{
  int v4; // r1
  char *v5; // r2
  char *v6; // r3
  int v7; // r4
  char *v8; // r3
  char v9; // t1
  char v10; // t1
  char v11; // t1
  char v12; // t1
  char v13; // t1
  __int64 v15; // [sp+0h] [bp-10h]

  WORD1(v15) = HIWORD(a3);
  HIWORD(v15) = HIWORD(a4);
  LOBYTE(v15) = -72;
  dword_40011410 = 8;
  v4 = 0;
  v5 = byte_20000008;
  do
  {
    dword_40011414 = 64;
    WORD2(v15) = (unsigned __int8)dword_4001140C;
    dword_4001140C = (unsigned __int8)dword_4001140C;
    dword_40011410 = 16;
    v6 = v5;
    v7 = 40;
    do
    {
      dword_40011414 = 64;
      v9 = *v6;
      v8 = v6 + 1;
      BYTE1(v15) = v9;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v10 = *v8++;
      BYTE1(v15) = v10;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v11 = *v8++;
      BYTE1(v15) = v11;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v12 = *v8++;
      BYTE1(v15) = v12;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v13 = *v8;
      v6 = v8 + 1;
      BYTE1(v15) = v13;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      --v7;
    }
    while ( v7 );
    ++v4;
    v5 += 200;
  }
  while ( v4 < 16 );
  dword_40011414 = 8;
  return v15;
}

