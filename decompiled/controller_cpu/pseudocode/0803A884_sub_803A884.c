// Function: sub_803A884 @ 0x0803A884
__int64 __fastcall sub_803A884(_BYTE *a1, unsigned int a2, __int64 a3)
{
  __int16 v5; // r6
  bool v6; // zf
  __int16 v7; // r0
  __int64 v9; // [sp+0h] [bp-18h] BYREF

  v9 = a3;
  v5 = a3;
  if ( a1 || MEMORY[2] >= 5u )
  {
    v6 = HIDWORD(a3) == 1;
    if ( HIDWORD(a3) != 1 )
      v6 = HIDWORD(a3) == 3;
    if ( v6 )
    {
      sub_803A99A(a1, a2);
      if ( a2 >= 2 )
      {
        v7 = sub_802EF6C(a2, (unsigned __int16)(v5 - 1), 1, (unsigned __int8)(a1[3] - 4), (_BYTE *)&v9 + 4);
        sub_802FBE8(
          (unsigned __int8)(*a1 + 2),
          (unsigned __int8)(BYTE4(v9) + a1[1] + 2),
          (unsigned __int8)(a1[2] - 4),
          v7,
          1);
      }
    }
  }
  return v9;
}

