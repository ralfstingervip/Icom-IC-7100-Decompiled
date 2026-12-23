// Function: sub_8005540 @ 0x08005540
int __fastcall sub_8005540(int a1, char *a2, unsigned int a3, unsigned int a4)
{
  char *v5; // r8
  int v6; // r0
  unsigned __int8 v8; // r7
  int v9; // r0
  char v10; // r5

  v5 = a2;
  v6 = a3;
  v8 = 0;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    v6 = sub_80048B4(a2, byte_20001D90, a3);
    v5 = byte_20001D90;
  }
  if ( a4 )
  {
    if ( a1 == 6 )
      v9 = sub_8030528(v5, v6);
    else
      v9 = sub_802FD28(v5, v6);
    v10 = v9;
    if ( v9 && a4 < sub_802FD98(a1, v5, v9, 0, 0, 0) )
      return (unsigned __int8)(v10 + 1);
  }
  return v8;
}

