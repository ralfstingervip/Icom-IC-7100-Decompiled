// Function: sub_8060208 @ 0x08060208
int __fastcall sub_8060208(int a1, int a2, _BYTE *a3, _BYTE *a4)
{
  int v7; // r3
  void *v8; // r2
  int result; // r0

  *a4 = *a3;
  if ( byte_20001072 )
  {
    if ( byte_20001073 )
    {
      v7 = 9;
      v8 = &unk_8066880;
    }
    else
    {
      v7 = 5;
      v8 = &unk_80668B0;
    }
  }
  else
  {
    v7 = 2;
    v8 = &unk_80668CC;
  }
  result = sub_8060D34(a1, a2, v8, v7);
  if ( result == 255 )
    result = sub_8060D34(a1, a2, &unk_80668D8, 4);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

