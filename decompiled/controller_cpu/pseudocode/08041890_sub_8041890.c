// Function: sub_8041890 @ 0x08041890
void __fastcall sub_8041890(int a1, _BYTE *a2, int a3)
{
  char *v4; // r10
  int v5; // r3
  char v6; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v4 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  if ( v4[293] )
  {
    byte_20001F78 = *a2 - 116;
    byte_20001F79 = a2[1] + 10;
    byte_20001F7A = 0;
    byte_20001F7B = 0;
    dword_20001F7C = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, v5);
    v6 = 108;
  }
  else
  {
    v6 = -124;
  }
  byte_20001F7A = v6;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 9;
  byte_20001F0D = 0;
  byte_20001F0C = 16;
  JUMPOUT(0x8041E66);
}

