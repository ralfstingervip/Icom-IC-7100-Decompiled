// Function: sub_8030348 @ 0x08030348
__int64 __fastcall sub_8030348(unsigned int a1, unsigned int a2)
{
  char v2; // r4
  char v3; // r5
  unsigned __int8 v4; // r4
  unsigned __int8 v5; // r5
  unsigned __int8 *v6; // r6
  int v7; // r7
  char *v8; // r9
  int v9; // r10
  __int64 v11; // [sp+0h] [bp-28h] BYREF

  v2 = a1;
  v3 = a2;
  LODWORD(v11) = 197121;
  sub_8004596((int)&unk_80303A8, a1, a2, 0);
  v4 = v2 + 50;
  v5 = v3 + 51;
  v6 = (unsigned __int8 *)&v11;
  v7 = 3;
  do
  {
    v8 = (char *)&unk_200010F3;
    v9 = 36;
    do
    {
      if ( (unsigned __int8)v8[277] == *v6 )
        sub_80303B0(v4, v5, v8 + 276);
      v8 -= 5;
      --v9;
    }
    while ( v9 );
    ++v6;
    --v7;
  }
  while ( v7 );
  return v11;
}

