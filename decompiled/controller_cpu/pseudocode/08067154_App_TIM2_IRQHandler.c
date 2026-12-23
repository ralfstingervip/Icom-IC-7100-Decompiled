// Function: App_TIM2_IRQHandler @ 0x08067154
// positive sp value has been detected, the output may be wrong!
int (__fastcall *__fastcall App_TIM2_IRQHandler(
        int a1,
        int a2,
        int a3,
        int a4,
        int a5))(int a1, int a2, int a3, unsigned __int8 *a4)
{
  int (__fastcall *result)(int, int, int, unsigned __int8 *); // r0
  int v12; // [sp-4h] [bp-Ch]
  unsigned int v13; // [sp-4h] [bp-Ch]
  char v14; // [sp+0h] [bp-8h]
  char v15; // [sp+0h] [bp-8h]

  sub_8040D2A(a1, a2, a3, a4, v13, v14);
  sub_8066A9C();
  _R2 = v12;
  _R0 = dword_2001345C;
  __asm { MSR.W   BASEPRI, R0 }
  result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(HIBYTE(word_20013444) - 1);
  _ZF = HIBYTE(word_20013444) == 1;
  --HIBYTE(word_20013444);
  if ( _ZF )
  {
    result = (int (__fastcall *)(int, int, int, unsigned __int8 *))HIBYTE(dword_20013440);
    if ( HIBYTE(dword_20013440) != 1 )
    {
      result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(unsigned __int16)word_2001344A;
      if ( word_2001344A )
      {
        result = (int (__fastcall *)(int, int, int, unsigned __int8 *))*((_DWORD *)*(&off_8066F70
                                                                                   + (unsigned __int16)word_2001344A)
                                                                       + 3);
        if ( !result )
        {
          if ( (v15 & 8) == 0 )
          {
            __asm { MSR.W   BASEPRI, R2 }
            __asm { POP     {PC} }
          }
          return sub_8040DF4;
        }
      }
      if ( (v15 & 8) != 0 )
        return sub_8040DF4;
    }
  }
  __asm { MSR.W   BASEPRI, R2 }
  return result;
}

