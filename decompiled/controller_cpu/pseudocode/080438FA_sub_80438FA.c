// Function: sub_80438FA @ 0x080438FA
unsigned int __fastcall sub_80438FA(int a1, _BYTE *a2, int a3)
{
  char *v4; // r8
  char v5; // r0
  char v6; // r0

  byte_20001F04[0] = 7;
  byte_20001F78 = *a2 + 3;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 18;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v4 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v4 + 274), 3);
  byte_20001F0C = v5;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 21;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -118;
  sub_802FD28((int)(v4 + 277), 23);
  byte_20001F0C = v6;
  dword_20001F08 = (int)(v4 + 277);
  return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}

