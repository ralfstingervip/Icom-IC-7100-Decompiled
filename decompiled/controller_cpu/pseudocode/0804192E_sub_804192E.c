// Function: sub_804192E @ 0x0804192E
void __fastcall sub_804192E(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  unsigned __int8 *v8; // r8
  char v9; // r0
  int v10; // r0
  int v11; // r11
  int v12; // r1
  char v13; // r0
  int v14; // r0

  v8 = (unsigned __int8 *)&dword_20001044 + 78 * a3;
  if ( v8[319] )
  {
    byte_20001F78 = *a2 - 116;
    byte_20001F79 = a2[1] + 4;
    byte_20001F7A = 0;
    byte_20001F7B = 0;
    dword_20001F7C = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, (int)a4);
    v9 = -124;
  }
  else
  {
    v9 = -100;
  }
  byte_20001F7A = v9;
  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F0D = 0;
  v10 = v8[274];
  if ( v10 == 1 )
  {
    byte_20001F04[0] = 3;
    v11 = (int)(v8 + 292);
    v12 = 8;
  }
  else if ( v10 == 2 )
  {
    byte_20001F04[0] = 3;
    v11 = (int)(v8 + 308);
    v12 = 11;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v11 = (int)(v8 + 276);
    v12 = 16;
  }
  sub_802FD28(v11, v12);
  byte_20001F0C = v13;
  dword_20001F08 = v11;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  byte_20001F78 = *a2 + 17;
  byte_20001F79 = a2[1] + 15;
  byte_20001F7A = 48;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 8;
  dword_20001F08 = (int)(v8 + 300);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v14 = v8[274];
  if ( v8[275] )
  {
    if ( v14 != 2 )
    {
      byte_20001F78 = *a2 + 81;
      byte_20001F79 = a2[1] + 17;
      byte_20001F7A = 62;
      byte_20001F04[0] = 2;
      byte_20001F0D = 0;
      byte_20001F0C = 11;
LABEL_15:
      JUMPOUT(0x80438E8);
    }
  }
  else if ( v14 != 1 )
  {
    byte_20001F78 = *a2 + 81;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    byte_20001F0C = 8;
    goto LABEL_15;
  }
  JUMPOUT(0x80421CE);
}

