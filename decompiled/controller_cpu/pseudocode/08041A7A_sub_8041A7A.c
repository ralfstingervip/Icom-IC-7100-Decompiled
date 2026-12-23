// Function: sub_8041A7A @ 0x08041A7A
void __fastcall sub_8041A7A(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r10
  int v9; // r11
  int v10; // r1
  char v11; // r0
  unsigned __int8 v12; // r2
  int v13; // r3
  int v14; // r1

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -104;
  byte_20001F0D = 0;
  v8 = (char *)&dword_20001044 + 78 * a3;
  if ( v8[274] == 1 )
  {
    byte_20001F04[0] = 3;
    v9 = (int)(v8 + 293);
    v10 = 13;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v9 = (int)(v8 + 275);
    v10 = 18;
  }
  sub_802FD28(v9, v10);
  byte_20001F0C = v11;
  dword_20001F08 = v9;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  if ( v8[274] != 1 )
  {
    byte_20001F78 = *a2 + 11;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    byte_20001F0C = 13;
    dword_20001F08 = (int)(v8 + 293);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  }
  if ( v8[306] )
  {
    v12 = 0;
    v13 = 0;
    v14 = (unsigned __int8)v8[307];
    if ( v14 == 1 )
    {
      v12 = v8[308] + 1;
    }
    else if ( v14 == 2 )
    {
      v12 = v8[308] + 1;
      v13 = 1;
    }
    byte_20001F78 = *a2 + 113;
    byte_20001F79 = a2[1] + 15;
    sub_802E524((unsigned __int8)byte_20001F78, (unsigned __int8)byte_20001F79, v12, 2, 1, v13);
    byte_20001F78 = *a2 + 0x80;
    byte_20001F79 = a2[1] + 17;
    byte_20001F7A = 31;
    byte_20001F04[0] = 2;
    byte_20001F0D = 2;
    byte_20001F0C = 5;
    JUMPOUT(0x80438E8);
  }
  JUMPOUT(0x80421CE);
}

