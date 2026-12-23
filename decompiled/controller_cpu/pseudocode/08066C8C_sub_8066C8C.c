// Function: sub_8066C8C @ 0x08066C8C
int __fastcall sub_8066C8C(int a1, int a2)
{
  int v2; // r4
  int v3; // r5
  int v4; // r8
  _BYTE *v5; // r6

  v2 = a2 << 9;
  v3 = 0;
  v4 = -25;
  if ( HIBYTE(dword_20013440) != 1 && !HIBYTE(word_20013444) )
  {
    if ( (byte_8066F14[(unsigned __int16)word_2001344A] & 4) != 0 )
    {
      return -9;
    }
    else if ( v2 >= -1 )
    {
      v5 = *(&off_8066F70 + (unsigned __int16)word_2001344A);
      sub_80333F0();
      if ( v5[10] )
      {
        --v5[10];
      }
      else if ( v2 )
      {
        if ( dword_20013440 || word_20013444 )
        {
          v3 = -25;
        }
        else
        {
          sub_8033266((unsigned __int8)word_2001344A);
          v5[6] = 68;
          v5[8] = 0;
          if ( v2 != -1 )
          {
            sub_8033490(word_2001344A, (int)v5, (int *)&qword_2001344C, v2);
            v5[6] |= 0x80u;
          }
          byte_20013447 = 1;
        }
      }
      else
      {
        v3 = -50;
      }
      return sub_803340E(v3);
    }
    else
    {
      return -17;
    }
  }
  return v4;
}

