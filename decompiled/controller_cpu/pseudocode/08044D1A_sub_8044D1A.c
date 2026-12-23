// Function: sub_8044D1A @ 0x08044D1A
void __fastcall sub_8044D1A(int a1, int a2, _BYTE *a3, int a4, _BYTE *a5, char *a6)
{
  char *v8; // r10
  int v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v8 = (char *)&dword_20001044 + 78 * a4;
  v9 = (unsigned __int8)v8[274];
  if ( v8[274] )
  {
    if ( v9 == 1 )
    {
      byte_20001F04[0] = 7;
      sub_802FD28((int)(v8 + 275), 19);
      byte_20001F0C = v11;
      dword_20001F08 = (int)(v8 + 275);
      JUMPOUT(0x80438EE);
    }
    if ( v9 != 2 )
LABEL_9:
      JUMPOUT(0x80421CE);
  }
  else
  {
    byte_20001F7A = 12;
    byte_20001F04[0] = 7;
    sub_802FD28((int)(v8 + 294), 2);
    byte_20001F0C = v10;
    dword_20001F08 = (int)(v8 + 294);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
    byte_20001F78 = *a3 + 19;
    byte_20001F7A = -118;
  }
  sub_80404A6(0, byte_20001F04, 0);
  sub_802FD28((int)(v8 + 275), 19);
  byte_20001F0C = v12;
  dword_20001F08 = (int)(v8 + 275);
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  goto LABEL_9;
}

