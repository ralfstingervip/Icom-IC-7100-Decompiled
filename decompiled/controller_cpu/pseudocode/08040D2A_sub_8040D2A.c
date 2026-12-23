// Function: sub_8040D2A @ 0x08040D2A
int __fastcall sub_8040D2A(int a1, int a2, int a3, int a4, unsigned int CPSR, char a6)
{
  bool v6; // zf
  int result; // r0

  __disable_irq();
  CPSR = __get_CPSR();
  v6 = HIBYTE(word_20013444) == 0;
  result = HIBYTE(word_20013444) + 1;
  ++HIBYTE(word_20013444);
  if ( v6 )
  {
    result = HIBYTE(dword_20013440);
    if ( HIBYTE(dword_20013440) != 1 )
    {
      result = (unsigned __int16)word_2001344A;
      if ( word_2001344A )
      {
        result = *((_DWORD *)*(&off_8066F70 + (unsigned __int16)word_2001344A) + 3);
        if ( !result )
        {
          CPSR = (unsigned int)&CPSR;
          result = __get_CPSR();
          __enable_irq();
          return result;
        }
      }
      if ( (a6 & 8) != 0 )
        result = __get_CPSR();
    }
  }
  __enable_irq();
  return result;
}

