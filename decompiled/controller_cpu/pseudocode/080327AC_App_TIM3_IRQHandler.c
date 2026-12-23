// Function: App_TIM3_IRQHandler @ 0x080327AC
char *__fastcall App_TIM3_IRQHandler(int a1, int a2, int a3, int a4)
{
  int v4; // r1
  char *result; // r0
  bool v6; // zf
  int v7; // r2
  char v8; // r1
  bool v9; // zf

  sub_80023A8((int)TIM3_CR1, 2);
  word_20001E9E = sub_8002394((int)TIM3_CR1);
  word_20001E9C = sub_8002390((int)TIM3_CR1);
  if ( sub_8002398((int)TIM3_CR1, 1) )
  {
    sub_80023A6();
    goto LABEL_30;
  }
  if ( (byte_20001F90 & 2) != 0 )
    return (char *)a4;
  if ( (unsigned int)(unsigned __int16)word_20001E9E - 61 < 0x7D )
  {
    if ( (unsigned int)(unsigned __int16)word_20001E9C - 184 >= 0x7D )
    {
      if ( (unsigned int)(unsigned __int16)word_20001E9C - 307 >= 0x7D )
      {
        if ( (unsigned int)(unsigned __int16)word_20001E9C - 553 >= 0x7D )
          goto LABEL_30;
        v4 = 2;
      }
      else
      {
        v4 = 1;
      }
    }
    else
    {
      v4 = 0;
    }
    if ( (byte_20001F90 & 1) == 0 )
    {
      if ( !v4 )
      {
        ++byte_20001E90;
        return (char *)a4;
      }
      if ( v4 == 2 && (unsigned int)(unsigned __int8)byte_20001E90 - 3 < 5 )
      {
        byte_20001E92 = 0;
        byte_20001E91 = 0;
        byte_20001F90 |= 1u;
        return (char *)a4;
      }
      goto LABEL_30;
    }
    v6 = v4 == 0;
    if ( v4 )
      v6 = v4 == 1;
    if ( v6 )
    {
      v7 = (unsigned __int8)byte_20001E92;
      *(_WORD *)&byte_20001E8C[2 * (unsigned __int8)byte_20001E92 + 8] = v4
                                                                       | (2
                                                                        * *(_WORD *)&byte_20001E8C[2
                                                                                                 * (unsigned __int8)byte_20001E92
                                                                                                 + 8]);
      v8 = ++byte_20001E91;
      v9 = v7 == 3;
      if ( v7 == 3 )
        v9 = v8 == 9;
      if ( v9 )
      {
        word_20001E9A *= 2;
        byte_20001F90 |= 2u;
        byte_20001F90 &= ~1u;
        return (char *)a4;
      }
      if ( v8 == 10 )
      {
        byte_20001E91 = 0;
        byte_20001E92 = v7 + 1;
        return (char *)a4;
      }
      return (char *)a4;
    }
  }
LABEL_30:
  byte_20001F90 &= ~1u;
  result = byte_20001E8C;
  byte_20001E90 = 0;
  return result;
}

