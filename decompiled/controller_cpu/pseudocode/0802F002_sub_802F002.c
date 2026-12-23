// Function: sub_802F002 @ 0x0802F002
unsigned __int8 *__fastcall sub_802F002(unsigned int a1, unsigned int a2, char a3, char a4)
{
  unsigned __int8 v8; // r7
  unsigned __int8 v9; // r8
  unsigned __int8 v10; // r10
  char v11; // r11
  unsigned __int8 v12; // r6

  v8 = a1 + 4;
  v9 = a3 - 8;
  sub_802EEAC((unsigned __int8)(a1 + 4), a2, (unsigned __int8)(a3 - 8));
  sub_802EEAC(v8, (unsigned __int8)(a2 + 1), v9);
  v10 = a4 - 8;
  sub_802F0FA(a1, (unsigned __int8)(a2 + 4), (unsigned __int8)(a4 - 8));
  sub_802F0FA((unsigned __int8)(a1 + 1), (unsigned __int8)(a2 + 4), (unsigned __int8)(a4 - 8));
  v11 = a4 + a2;
  sub_802EEAC(v8, (unsigned __int8)(v11 - 2), v9);
  sub_802EEAC(v8, (unsigned __int8)(v11 - 1), v9);
  v12 = a3 + a1;
  sub_802F0FA((unsigned __int8)(v12 - 2), (unsigned __int8)(a2 + 4), v10);
  sub_802F0FA((unsigned __int8)(v12 - 1), (unsigned __int8)(a2 + 4), v10);
  sub_8004596((int)&unk_802F0D0, a1, a2, 0);
  v12 -= 4;
  sub_8004596((int)&unk_802F0D8, v12, a2, 0);
  sub_8004596((int)&unk_802F0E0, v12, (unsigned __int8)(v11 - 4), 0);
  return sub_8004596((int)&unk_802F0E8, a1, (unsigned __int8)(v11 - 4), 0);
}

