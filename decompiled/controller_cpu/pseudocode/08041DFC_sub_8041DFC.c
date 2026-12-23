// Function: sub_8041DFC @ 0x08041DFC
__int64 __fastcall sub_8041DFC(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r10
  __int64 v10; // [sp+0h] [bp-28h]

  byte_20001F78 = *a2 + 7;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 2;
  v8 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 21;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -118;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  byte_20001F0C = 13;
  dword_20001F08 = (int)(v8 + 276);
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, 0x8Au, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  return v10;
}

