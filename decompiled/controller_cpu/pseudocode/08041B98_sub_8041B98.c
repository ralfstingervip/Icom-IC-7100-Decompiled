// Function: sub_8041B98 @ 0x08041B98
void __fastcall sub_8041B98(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r10
  int v9; // r11
  int v10; // r1
  char v11; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -104;
  byte_20001F0D = 0;
  v8 = (char *)&dword_20001044 + 78 * a3;
  if ( v8[274] == 1 )
  {
    byte_20001F04[0] = 3;
    v9 = (int)(v8 + 291);
    v10 = 8;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v9 = (int)(v8 + 275);
    v10 = 16;
  }
  sub_802FD28(v9, v10);
  byte_20001F0C = v11;
  dword_20001F08 = v9;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  if ( v8[274] != 1 )
  {
    byte_20001F78 = *a2 + 81;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    byte_20001F0C = 8;
    JUMPOUT(0x80438E8);
  }
  JUMPOUT(0x80421CE);
}

