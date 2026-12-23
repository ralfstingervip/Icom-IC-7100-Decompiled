// Function: sub_803B380 @ 0x0803B380
__int64 __fastcall sub_803B380(int a1, unsigned __int8 *a2, __int64 a3)
{
  int v5; // r6
  bool v6; // zf
  int v7; // r3
  int v8; // r3
  char v9; // r5
  int v10; // r6
  int v11; // r0
  unsigned __int8 *v12; // r1
  int v13; // r0
  unsigned __int8 *v14; // r1
  int v15; // r0
  _QWORD v17[4]; // [sp+0h] [bp-20h] BYREF

  v17[0] = a3;
  v5 = a3;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 && (unsigned int)(a3 - 1) <= 3 )
  {
    HIDWORD(v17[0]) = &unk_804C474;
    sub_803A74A((unsigned __int8 *)a1, (int *)v17 + 1, 0, SHIDWORD(a3));
    LOBYTE(v17[0]) = *(_BYTE *)a1;
    BYTE1(v17[0]) = *(_BYTE *)(a1 + 1) + 13;
    WORD1(v17[0]) = *(_WORD *)(a1 + 2);
    HIDWORD(v17[0]) = (char *)&unk_804C6E0 + 8 * v5 - 8;
    sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v7);
    LOBYTE(v17[0]) = *(_BYTE *)a1 + 10;
    BYTE1(v17[0]) = *(_BYTE *)(a1 + 1) + 6;
    v9 = LOBYTE(v17[0]) + 10;
    if ( *a2 )
    {
      v10 = 0;
      do
      {
        v11 = byte_803B9D0[2 * v10];
        LOBYTE(v17[0]) = byte_803B9D0[2 * v10 + 1] + v9;
        HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v11;
        sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
        v10 = (unsigned __int8)(v10 + 1);
      }
      while ( v10 < *a2 );
    }
    if ( a2[1] )
    {
      v12 = &byte_803B9D0[2 * a2[1]];
      v13 = *(v12 - 2);
      LOBYTE(v17[0]) = *(v12 - 1) + v9;
      HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v13;
      sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
    }
    if ( a2[2] )
    {
      v14 = &byte_803B9D0[2 * a2[2]];
      v15 = *(v14 - 2);
      LOBYTE(v17[0]) = *(v14 - 1) + v9;
      HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v15;
      sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
    }
  }
  return v17[0];
}

