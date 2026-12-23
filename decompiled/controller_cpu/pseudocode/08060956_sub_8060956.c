// Function: sub_8060956 @ 0x08060956
int __fastcall sub_8060956(int a1, int a2, int a3, int a4)
{
  int result; // r0
  int v8; // r3
  void *v9; // r2

  result = sub_8060D34(a1, a2, &unk_8061000, 4);
  if ( result == 255 )
  {
    if ( byte_200010F6 )
    {
      v8 = 3;
      v9 = &unk_8061048;
    }
    else
    {
      v8 = 10;
      v9 = &unk_8061014;
    }
    result = sub_8060D34(a1, a2, v9, v8);
  }
  if ( result != 255 )
    *(_BYTE *)(a4 + 1) = result;
  return result;
}

