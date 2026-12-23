// Function: sub_80421E0 @ 0x080421E0
unsigned int __fastcall sub_80421E0(int a1, _BYTE *a2, int a3)
{
  char *v4; // r7
  _BYTE *v5; // r1
  char *v6; // r2
  int v7; // r3
  _BYTE *v8; // r1
  int v9; // r2

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v4 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F7A = -118;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  v5 = &unk_20001F4C;
  v6 = v4;
  v7 = 8;
  do
  {
    *v5++ = v6[277];
    ++v6;
    --v7;
  }
  while ( v7 );
  byte_20001F79 = a2[1] + 2;
  byte_20001F0C = 8;
  dword_20001F08 = (int)&unk_20001F4C;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v8 = &unk_20001F54;
  v9 = 5;
  do
  {
    *v8++ = v4[285];
    ++v4;
    --v9;
  }
  while ( v9 );
  byte_20001F79 = a2[1] + 15;
  byte_20001F0C = 5;
  dword_20001F08 = (int)&unk_20001F54;
  return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}

