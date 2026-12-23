// Function: sub_8043688 @ 0x08043688
void __fastcall sub_8043688(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r9
  char v9; // r0

  sub_803C078(*a2 + 4, a2[1] + 5, (int)&unk_804D758, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  v8 = (char *)&dword_20001044 + 25 * a3;
  sub_802FD28((int)(v8 + 51), 20);
  byte_20001F0C = v9;
  dword_20001F08 = (int)(v8 + 51);
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  JUMPOUT(0x8044D10);
}

