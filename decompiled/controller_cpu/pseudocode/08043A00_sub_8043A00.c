// Function: sub_8043A00 @ 0x08043A00
void __fastcall sub_8043A00(int a1, _BYTE *a2, unsigned __int8 a3, _BYTE *a4, char *a5)
{
  char *v6; // r9
  int *v7; // r11
  unsigned int v8; // r2
  int v9; // r1
  char v10; // r0
  char v11; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -104;
  byte_20001F0D = 0;
  sub_8040B4C((int)&byte_20001EA0, 20, 0x20u);
  byte_20001EA0 = 42;
  v6 = (char *)&dword_20001044 + 78 * a3;
  if ( v6[274] == 1 )
  {
    byte_20001F04[0] = 3;
    v7 = (int *)(v6 + 291);
    if ( v6[299] == 1 )
    {
      v8 = 8;
LABEL_7:
      sub_8030688(dword_20001EA1, v7, v8);
      sub_802FD28((int)&byte_20001EA0, 20);
      v7 = (int *)&byte_20001EA0;
      goto LABEL_10;
    }
    v9 = 8;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v7 = (int *)(v6 + 275);
    if ( v6[299] == 1 )
    {
      v8 = 16;
      goto LABEL_7;
    }
    v9 = 16;
  }
  sub_802FD28((int)v7, v9);
LABEL_10:
  byte_20001F0C = v10;
  dword_20001F08 = (int)v7;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  if ( v6[274] != 1 )
  {
    byte_20001F78 = *a2 + 81;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    sub_802FD28((int)(v6 + 291), 8);
    byte_20001F0C = v11;
    dword_20001F08 = (int)(v6 + 291);
    JUMPOUT(0x80438F2);
  }
  JUMPOUT(0x8042058);
}

