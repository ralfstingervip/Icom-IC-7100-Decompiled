// Function: sub_8060786 @ 0x08060786
int __fastcall sub_8060786(int a1, int a2, int a3, int a4)
{
  int v7; // r0
  bool v8; // zf
  void *v9; // r2

  v7 = sub_8060D34(a1, a2, &unk_8060DF8, 4);
  if ( v7 == 255 )
  {
    if ( byte_2000107A < 0 )
    {
      v7 = sub_8060D34(a1, a2, &unk_8060E40, 7);
      if ( v7 != 255 )
        goto LABEL_16;
      if ( byte_200010DC == 10 )
        return a4;
      if ( byte_200010DC )
        v9 = &unk_8060E70;
      else
        v9 = &unk_8060E64;
    }
    else
    {
      v7 = sub_8060D34(a1, a2, &unk_8060E0C, 5);
      if ( v7 != 255 )
        goto LABEL_16;
      if ( byte_200010DC == 10 )
        return a4;
      v8 = byte_200010DC == 0;
      if ( byte_200010DC )
        v8 = byte_200010DC == 3;
      if ( v8 )
        v9 = &unk_8060E28;
      else
        v9 = &unk_8060E34;
    }
    v7 = sub_8060D34(a1, a2, v9, 2);
  }
LABEL_16:
  if ( v7 != 255 )
    *(_BYTE *)(a4 + 1) = v7;
  return a4;
}

