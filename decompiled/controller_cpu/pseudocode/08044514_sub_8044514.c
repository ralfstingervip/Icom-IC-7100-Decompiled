// Function: sub_8044514 @ 0x08044514
void __fastcall sub_8044514(int a1, _BYTE *a2, int a3)
{
  char *v4; // r7
  char v5; // r0
  int v6; // r8
  int v7; // r0
  unsigned int v8; // r7
  int v9; // r9
  char v10; // r8
  char v11; // r0
  char v12; // r0
  _BYTE v13[36]; // [sp+4h] [bp-24h] BYREF

  v13[0] = 0;
  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  v4 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v4 + 274), 3);
  byte_20001F0C = v5;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -118;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  v6 = (int)(v4 + 277);
  sub_802FD28((int)(v4 + 277), 24);
  v8 = v7;
  byte_20001F0C = v7;
  dword_20001F08 = v6;
  v9 = v6;
  v10 = byte_20001F78;
  sub_802FD88((unsigned __int8)byte_20001F04[0], v9, v7, (unsigned __int8)byte_20001F7A, (int)v13);
  v11 = v13[0];
  if ( v8 <= v13[0] )
    v11 = v8;
  v13[0] = v11;
  if ( v11 )
  {
    byte_20001F78 = v10;
    byte_20001F79 += byte_20001F7B + 1;
    LOBYTE(v8) = v8 - v13[0];
    sub_802FD88(
      (unsigned __int8)byte_20001F04[0],
      v13[0] + v9,
      (unsigned __int8)byte_20001F0C,
      (unsigned __int8)byte_20001F7A,
      (int)v13);
    v12 = v13[0];
    if ( (unsigned __int8)v8 <= (unsigned int)v13[0] )
      v12 = v8;
    v13[0] = v12;
    if ( v12 )
    {
      byte_20001F78 = v10;
      byte_20001F79 += byte_20001F7B + 1;
      LOBYTE(v8) = v8 - v13[0];
    }
  }
  if ( !(_BYTE)v8 )
  {
    byte_20001F78 = *a2 + 25;
    byte_20001F79 = a2[1] + 2;
    byte_20001F7A = -118;
    byte_20001F7B = 12;
    byte_20001F0D = 0;
    sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
  }
  JUMPOUT(0x8044D14);
}

