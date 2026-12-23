// Function: sub_8002192 @ 0x08002192
int __fastcall sub_8002192(int *a1, unsigned __int16 *a2, int a3, int a4)
{
  int v6; // r1
  int v7; // r2
  int v8; // r3
  int v9; // r6
  __int16 v10; // r6
  __int16 v11; // r6
  __int16 v12; // r2
  bool v13; // zf
  bool v14; // zf
  bool v15; // zf
  __int16 v16; // r0
  __int16 v17; // r6
  __int16 v18; // r2
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  __int16 v22; // r0

  v6 = a2[1];
  v7 = a2[2];
  v8 = a2[4];
  v9 = *a2;
  if ( *a2 )
  {
    if ( v9 == 4 )
    {
      sub_8002454(a1, v6, v7, v8);
      return sub_8002366(a1, a2[3], a4);
    }
    else
    {
      v13 = v9 == 8;
      v10 = *((_WORD *)a1 + 16);
      if ( v13 )
      {
        *((_WORD *)a1 + 16) = v10 & 0xFEFF;
        v11 = *((_WORD *)a1 + 16);
        v12 = v7 | a1[7] & 0xFF0C | (16 * v8);
        v13 = a1 == (int *)&unk_40012C00;
        if ( a1 != (int *)&unk_40012C00 )
          v13 = a1 == (int *)&unk_40013400;
        if ( v13 )
          goto LABEL_16;
        v14 = a1 == &TIM2_CR1;
        if ( a1 != &TIM2_CR1 )
          v14 = a1 == &TIM3_CR1;
        if ( v14 )
          goto LABEL_16;
        v15 = a1 == &TIM4_CR1;
        if ( a1 != &TIM4_CR1 )
          v15 = a1 == &TIM5_CR1;
        if ( v15 )
LABEL_16:
          v16 = v11 & 0xFDFF | ((_WORD)v6 << 8);
        else
          v16 = v11 & 0xF5FF | v6;
        *((_WORD *)a1 + 14) = v12;
        *((_WORD *)a1 + 16) = v16 | 0x100;
        return sub_8002374(a1, a2[3], a4);
      }
      else
      {
        *((_WORD *)a1 + 16) = v10 & 0xEFFF;
        v17 = *((_WORD *)a1 + 16);
        v18 = a1[7] & 0xCFF | ((_WORD)v7 << 8) | ((_WORD)v8 << 12);
        v19 = a1 == (int *)&unk_40012C00;
        if ( a1 != (int *)&unk_40012C00 )
          v19 = a1 == (int *)&unk_40013400;
        if ( v19 )
          goto LABEL_28;
        v20 = a1 == &TIM2_CR1;
        if ( a1 != &TIM2_CR1 )
          v20 = a1 == &TIM3_CR1;
        if ( v20 )
          goto LABEL_28;
        v21 = a1 == &TIM4_CR1;
        if ( a1 != &TIM4_CR1 )
          v21 = a1 == &TIM5_CR1;
        if ( v21 )
LABEL_28:
          v22 = v17 & 0xDFFF | ((_WORD)v6 << 12);
        else
          v22 = v17 & 0x7DFF | v6;
        *((_WORD *)a1 + 14) = v18;
        *((_WORD *)a1 + 16) = v22 | 0x1000;
        return sub_8002382(a1, a2[3], a4);
      }
    }
  }
  else
  {
    sub_80023B0(a1, v6, v7, v8);
    return sub_8002358(a1, a2[3], a4);
  }
}

