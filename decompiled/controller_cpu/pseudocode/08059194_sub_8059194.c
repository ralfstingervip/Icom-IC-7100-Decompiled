// Function: sub_8059194 @ 0x08059194
__int64 __fastcall sub_8059194(int a1, int a2, int a3, int a4)
{
  int v4; // r3
  int v5; // r3
  int v6; // r3
  int v7; // r3
  int v8; // r3
  int v9; // r3
  _QWORD v11[2]; // [sp+0h] [bp-10h] BYREF

  *(_WORD *)((char *)v11 + 3) = HIBYTE(a3);
  HIWORD(v11[0]) = HIWORD(a4);
  BYTE5(v11[0]) = 69;
  LOWORD(v11[0]) = word_200010F7;
  BYTE2(v11[0]) = byte_200010F6;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 0, a4);
  WORD2(v11[0]) = 28160;
  LOWORD(v11[0]) = word_200010FD;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 1, v4);
  WORD2(v11[0]) = 23040;
  LOWORD(v11[0]) = word_200010F9;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 2, v5);
  WORD2(v11[0]) = 24832;
  LOWORD(v11[0]) = word_200010FB;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 3, v6);
  WORD2(v11[0]) = 30976;
  LOWORD(v11[0]) = word_200010FF;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 4, v7);
  WORD2(v11[0]) = 22528;
  LOWORD(v11[0]) = (unsigned __int8)byte_20001101;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 5, v8);
  WORD2(v11[0]) = 27648;
  LOWORD(v11[0]) = (unsigned __int8)byte_20001102;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 6, v9);
  return v11[0];
}

