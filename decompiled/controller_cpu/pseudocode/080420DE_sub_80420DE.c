// Function: sub_80420DE @ 0x080420DE
void __fastcall sub_80420DE(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  unsigned __int8 *v8; // r10
  char v9; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v8 = (unsigned __int8 *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  if ( sub_8040ECC("-------- ", v8 + 295, 9) )
    v9 = 3;
  else
    v9 = 7;
  byte_20001F04[0] = v9;
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -118;
  byte_20001F0D = 0;
  byte_20001F0C = 9;
  dword_20001F08 = (int)(v8 + 295);
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, 0x8Au, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 15;
  byte_20001F7A = -118;
  byte_20001F0D = 0;
  byte_20001F0C = 18;
  dword_20001F08 = (int)(v8 + 277);
  sub_803E4F4(4, a3, (unsigned __int8 *)byte_20001F04, 0x8Au, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
}

