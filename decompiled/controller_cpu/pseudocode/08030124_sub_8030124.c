// Function: sub_8030124 @ 0x08030124
unsigned int __fastcall sub_8030124(unsigned int a1, unsigned int a2, int a3, int a4)
{
  char v4; // r5
  char v5; // r7
  char v7; // r6
  unsigned __int8 v8; // r0
  unsigned __int8 v9; // r1
  unsigned __int8 v10; // r6
  unsigned __int8 v11; // r4
  unsigned __int8 v13; // r9
  unsigned __int8 v14; // r11
  int v15; // r10

  v4 = a1;
  v5 = a2;
  if ( a3 == 1 )
  {
    v7 = a2 - 3;
    sub_8004596((int)&unk_8030250, (unsigned __int8)(a1 - 3), (unsigned __int8)(a2 - 3), 0);
    sub_803005E((unsigned __int8)(v4 - 1), (unsigned __int8)(v7 + 1), 3, 5);
    return sub_803005E((unsigned __int8)(v4 - 2), (unsigned __int8)(v5 - 1), 5, 3);
  }
  else
  {
    if ( (unsigned int)(a3 - 2) <= 1 )
    {
      if ( a1 < 7 )
        v8 = 0;
      else
        v8 = a1 - 6;
      if ( a2 < 5 )
        v9 = 0;
      else
        v9 = a2 - 4;
      v10 = v9 + 1;
      v11 = v8 + 1;
      if ( a3 == 2 )
      {
        v13 = v8;
        v14 = v9;
        v15 = (unsigned __int8)(a4 % 100 / 10);
        sub_8004596((int)&unk_80302A8 + 8 * v15, v8, v9, 2);
        sub_8004596((int)&unk_8030258 + 8 * v15, v11, v10, 0);
        sub_8004596((int)&unk_80302F8 + 8 * (unsigned __int8)(a4 % 10), (unsigned __int8)(v13 + 7), v14, 2);
      }
      else
      {
        sub_802FBE8(v8, v9, 13, 9, 0);
        sub_8004596((int)&unk_8030258 + 8 * (unsigned __int8)(a4 % 100 / 10), v11, v10, 1);
      }
      JUMPOUT(0x802F0F2);
    }
    return a4;
  }
}

