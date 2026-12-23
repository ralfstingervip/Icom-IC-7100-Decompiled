// Function: sub_8005416 @ 0x08005416
void __fastcall sub_8005416(int a1, int a2, int a3, unsigned __int8 a4, unsigned int a5, int a6, _BYTE *a7, char *a8)
{
  char v11; // r4
  int v12; // r0
  unsigned __int8 v13; // r3
  char *v14; // r5
  char v15; // r0

  v11 = a5;
  if ( byte_20001DDC[2 * a6] == 255 )
    byte_20001DDC[2 * a6] = sub_8005540(a1);
  if ( a1 == 6 )
    v12 = sub_8030528(a2, a3);
  else
    v12 = sub_802FD28(a2, a3);
  if ( a5 )
    v13 = a5 - 1;
  else
    v13 = 0;
  v14 = (char *)&byte_20001DDC[2 * a6];
  if ( v14[1] && a4 >= (unsigned int)sub_802FD98(a1, a2, v12, v13, 0, 0) )
    v14[1] = 0;
  if ( a5 >= byte_20001DDC[2 * a6] )
  {
    v11 = 0;
    v15 = 0;
  }
  else
  {
    v15 = 1;
  }
  *a7 = v11;
  *a8 = v15;
  JUMPOUT(0x800553A);
}

