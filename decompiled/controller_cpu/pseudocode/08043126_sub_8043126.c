// Function: sub_8043126 @ 0x08043126
void __fastcall sub_8043126(int a1, char *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r8
  int v9; // r2
  char v10; // r0
  int v11; // r3
  unsigned __int8 v12; // r0
  unsigned __int8 v13; // r1

  v8 = (char *)&dword_20001044 + 78 * a3;
  v9 = (unsigned __int8)v8[276];
  v10 = *a2;
  if ( v8[276] )
  {
    v12 = v10 + 1;
    byte_20001F78 = v12;
    v13 = a2[1] + 2;
    byte_20001F79 = a2[1] + 2;
    if ( (unsigned int)(v9 - 1) <= 1 )
      sub_803C078(v12, v13, (int)&unk_804D2C8 + 8 * v9 - 8, 0);
    byte_20001F78 = *a2 + 2;
    byte_20001F79 = a2[1] + 9;
    byte_20001F7A = 12;
    byte_20001F04[0] = 7;
    byte_20001F0D = 0;
    byte_20001F0C = 2;
    dword_20001F08 = (int)(v8 + 274);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  }
  else
  {
    byte_20001F78 = v10 + 2;
    byte_20001F79 = a2[1] + 1;
    byte_20001F7A = 12;
    byte_20001F04[0] = 7;
    byte_20001F0D = 0;
    byte_20001F0C = 2;
    dword_20001F08 = (int)(v8 + 274);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, v9);
    if ( v8[277] )
    {
      byte_20001F78 = *a2 + 5;
      byte_20001F79 = a2[1] + 16;
      byte_20001F7A = 0;
      byte_20001F7B = 0;
      dword_20001F7C = (int)&unk_804C3E4;
      sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, v11);
    }
  }
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 1;
  byte_20001F7A = 60;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 10;
  dword_20001F08 = (int)(v8 + 278);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 93;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 36;
  byte_20001F04[0] = 2;
  byte_20001F0D = 0;
  byte_20001F0C = 6;
  dword_20001F08 = (int)(v8 + 288);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 - 120;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 25;
  byte_20001F04[0] = 2;
  byte_20001F0D = 0;
  byte_20001F0C = 5;
  dword_20001F08 = (int)(v8 + 294);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 23;
  byte_20001F79 = a2[1] + 14;
  byte_20001F7A = -118;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F0D = 0;
  byte_20001F0C = 16;
  dword_20001F08 = (int)(v8 + 299);
  sub_803E4F4(4, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  JUMPOUT(0x8041E82);
}

