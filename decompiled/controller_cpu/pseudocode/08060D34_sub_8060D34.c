// Function: sub_8060D34 @ 0x08060D34
int __fastcall sub_8060D34(int a1, int a2, int *a3, int a4)
{
  int *v6; // r10
  int v7; // r6
  int i; // r7
  bool v9; // zf
  int *v11; // [sp+0h] [bp-20h] BYREF
  int v12; // [sp+4h] [bp-1Ch]

  v11 = a3;
  v12 = a4;
  v6 = a3;
  v7 = a4;
  for ( i = 255; v7; --v7 )
  {
    sub_8030688(&v11, v6, 5u);
    v9 = BYTE2(v11) == 0;
    if ( !BYTE2(v11) )
      v9 = HIBYTE(v11) == 0;
    if ( v9 )
      break;
    if ( a1 >= (unsigned int)(unsigned __int8)v11
      && a1 < BYTE2(v11) + (unsigned __int8)v11
      && a2 >= (unsigned int)BYTE1(v11)
      && a2 < HIBYTE(v11) + BYTE1(v11) )
    {
      return (unsigned __int8)v12;
    }
    v6 = (int *)((char *)v6 + 5);
  }
  return i;
}

