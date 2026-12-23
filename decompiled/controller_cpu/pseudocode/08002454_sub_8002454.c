// Function: sub_8002454 @ 0x08002454
int *__fastcall sub_8002454(int *result, __int16 a2, __int16 a3, __int16 a4)
{
  __int16 v4; // r4
  __int16 v5; // r2
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf
  __int16 v9; // r1

  *((_WORD *)result + 16) &= ~0x10u;
  v4 = *((_WORD *)result + 16);
  v5 = result[6] & 0xCFF | (a4 << 12) | (a3 << 8);
  v6 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v6 = result == (int *)&unk_40013400;
  if ( v6 )
    goto LABEL_11;
  v7 = result == &TIM2_CR1;
  if ( result != &TIM2_CR1 )
    v7 = result == &TIM3_CR1;
  if ( v7 )
    goto LABEL_11;
  v8 = result == &TIM4_CR1;
  if ( result != &TIM4_CR1 )
    v8 = result == &TIM5_CR1;
  if ( v8 )
LABEL_11:
    v9 = v4 & 0xFFDF | (16 * a2);
  else
    v9 = a2 | v4 & 0xFF5F;
  *((_WORD *)result + 12) = v5;
  *((_WORD *)result + 16) = v9 | 0x10;
  return result;
}

