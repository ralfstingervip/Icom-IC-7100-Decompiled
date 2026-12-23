// Function: sub_804205E @ 0x0804205E
int __fastcall sub_804205E(int a1, _BYTE *a2, int a3)
{
  char *v4; // r7

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 2;
  v4 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 19;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -113;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  byte_20001F0C = 20;
  dword_20001F08 = (int)(v4 + 276);
  return sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
}

