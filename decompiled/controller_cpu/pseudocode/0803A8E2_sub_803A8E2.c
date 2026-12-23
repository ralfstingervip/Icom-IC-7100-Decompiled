// Function: sub_803A8E2 @ 0x0803A8E2
__int64 __fastcall sub_803A8E2(unsigned __int8 *a1, unsigned __int8 *a2, __int64 a3)
{
  int v5; // r6
  int v6; // r0
  unsigned __int8 v7; // r7
  __int64 v9; // [sp+0h] [bp-20h] BYREF

  v9 = a3;
  v5 = HIDWORD(a3);
  if ( (_DWORD)a3 == 3 )
  {
    HIDWORD(v9) = &unk_804BD8C;
    sub_803A74A(a1, (int *)&v9 + 1, SHIDWORD(a3), SHIDWORD(a3));
    sub_802EEAC(*a1, (unsigned __int8)(a1[3] + a1[1]), a1[2]);
    ++*a1;
    a1[2] = 20;
LABEL_6:
    sub_803A5D4(a1, a2, 1);
    return v9;
  }
  if ( (_DWORD)a3 == 1 )
  {
    sub_802EEAC(*a1, a1[1], a1[2]);
    sub_802FD28(*((_DWORD *)a2 + 1), 20);
    v7 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), v6, 0, 0);
    sub_802FBE8(2u, (unsigned __int8)(a1[1] + 1), v7, 8, 1);
    sub_8004596((int)&unk_804BD94, 0, a1[1], 0);
    sub_8004596((int)&unk_804BD9C, (unsigned __int8)(v7 + 1), a1[1], v5);
    ++*a1;
    if ( *a2 == 1 )
      ++a1[1];
    goto LABEL_6;
  }
  return v9;
}

