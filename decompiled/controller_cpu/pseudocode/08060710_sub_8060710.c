// Function: sub_8060710 @ 0x08060710
int __fastcall sub_8060710(int a1, int a2, int a3, int a4)
{
  int v7; // r0
  void *v8; // r2
  bool v9; // zf
  void *v10; // r2

  v7 = sub_8060D34(a1, a2, &unk_8060D94, 5);
  if ( v7 == 255 )
  {
    if ( byte_200010A4
      || ((byte_2000107E & 1) != 0 || byte_200010E1 == 2 ? (v8 = &unk_8060DC4) : (v8 = &unk_8060DB0),
          v7 = sub_8060D34(a1, a2, v8, 4),
          v7 == 255) )
    {
      if ( byte_200010DC == 10 )
        return a4;
      v9 = byte_200010DC == 0;
      if ( byte_200010DC )
        v9 = byte_200010DC == 3;
      if ( v9 )
        v10 = &unk_8060DD8;
      else
        v10 = &unk_8060DE8;
      v7 = sub_8060D34(a1, a2, v10, 3);
    }
  }
  if ( v7 != 255 )
    *(_BYTE *)(a4 + 1) = v7;
  return a4;
}

