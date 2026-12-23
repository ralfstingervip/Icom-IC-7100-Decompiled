// Function: sub_8032DC8 @ 0x08032DC8
int __fastcall sub_8032DC8(int a1)
{
  int v1; // r4
  int v2; // r5
  int v4; // r8

  v1 = a1;
  v2 = 0;
  if ( a1 > 8 || (HIBYTE(word_20013444) || HIBYTE(dword_20013440) == 1) && !a1 )
    return -17;
  sub_80333F0();
  if ( !v1 )
    v1 = *((unsigned __int8 *)*(&off_8066F70 + (unsigned __int16)word_2001344A) + 9);
  v4 = (unsigned __int8)byte_20013464[2 * v1];
  if ( v4 != (unsigned __int8)byte_20013464[2 * v1 + 1] )
  {
    if ( (byte_8066F14[v4] & 4) != 0 )
    {
      v2 = -9;
    }
    else
    {
      sub_8033266(v4);
      sub_8033282((unsigned __int8)v1, v4);
      if ( (unsigned __int8)byte_20013449 >= v1 )
        byte_20013447 = 1;
    }
  }
  return sub_803340E(v2);
}

