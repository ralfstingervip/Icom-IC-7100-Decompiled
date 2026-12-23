// Function: sub_80608E0 @ 0x080608E0
int __fastcall sub_80608E0(int a1, int a2, int a3)
{
  int v6; // r3
  void *v7; // r2
  int result; // r0

  if ( byte_200010DC )
  {
    if ( byte_200010DC != 3 || !HIBYTE(word_200010FF) )
      goto LABEL_3;
  }
  else if ( !byte_200010F6 )
  {
LABEL_3:
    v6 = 6;
    v7 = &unk_8060FC8;
LABEL_4:
    result = sub_8060D34(a1, a2, v7, v6);
    goto LABEL_5;
  }
  result = sub_8060D34(a1, a2, &unk_8060FC8, 6);
  if ( result == 255 )
  {
    v6 = 2;
    v7 = &unk_8060FE8;
    goto LABEL_4;
  }
LABEL_5:
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}

