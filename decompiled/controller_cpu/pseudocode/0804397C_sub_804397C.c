// Function: sub_804397C @ 0x0804397C
int __fastcall sub_804397C(int a1, _BYTE *a2, int a3)
{
  char *v4; // r8
  char v5; // r0
  char v6; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 24;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  v4 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v4 + 274), 4);
  byte_20001F0C = v5;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 31;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  sub_802FD28((int)(v4 + 278), 70);
  byte_20001F0C = v6;
  dword_20001F08 = (int)(v4 + 278);
  return sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
}

