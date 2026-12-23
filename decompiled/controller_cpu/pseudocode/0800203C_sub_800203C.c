// Function: sub_800203C @ 0x0800203C
int *__fastcall sub_800203C(int *result, int a2)
{
  __int16 v2; // r3
  bool v3; // zf
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf

  v2 = *(_WORD *)result;
  v3 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v3 = result == (int *)&unk_40013400;
  if ( v3 )
    goto LABEL_11;
  v4 = result == &TIM2_CR1;
  if ( result != &TIM2_CR1 )
    v4 = result == &TIM3_CR1;
  if ( v4 )
    goto LABEL_11;
  v5 = result == &TIM4_CR1;
  if ( result != &TIM4_CR1 )
    v5 = result == &TIM5_CR1;
  if ( v5 )
LABEL_11:
    v2 = v2 & 0xFF8F | *(_WORD *)(a2 + 2);
  v6 = result == &TIM6_CR1;
  if ( result != &TIM6_CR1 )
    v6 = result == &TIM7_CR1;
  if ( !v6 )
    v2 = v2 & 0xFCFF | *(_WORD *)(a2 + 6);
  *(_WORD *)result = v2;
  *((_WORD *)result + 22) = *(_WORD *)(a2 + 4);
  *((_WORD *)result + 20) = *(_WORD *)a2;
  v7 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v7 = result == (int *)&unk_40013400;
  if ( v7 )
    goto LABEL_23;
  v8 = result == (int *)&unk_40014000;
  if ( result != (int *)&unk_40014000 )
    v8 = result == (int *)&unk_40014400;
  if ( v8 || result == (int *)&unk_40014800 )
LABEL_23:
    *((_WORD *)result + 24) = *(unsigned __int8 *)(a2 + 8);
  *((_WORD *)result + 10) = 1;
  return result;
}

