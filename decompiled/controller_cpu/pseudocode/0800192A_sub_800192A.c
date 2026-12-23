// Function: sub_800192A @ 0x0800192A
int __fastcall sub_800192A(int a1, int *a2)
{
  int v4; // r0
  int v5; // r1
  unsigned int v6; // r0
  unsigned int v7; // r1
  unsigned int v8; // r1
  unsigned int v9; // r0
  unsigned int v10; // r1
  unsigned int v11; // r1
  int result; // r0
  _BYTE v13[8]; // [sp+0h] [bp-20h] BYREF
  int v14; // [sp+8h] [bp-18h]
  int v15; // [sp+Ch] [bp-14h]

  *(_WORD *)(a1 + 16) = *(_WORD *)(a1 + 16) & 0xCFFF | *((_WORD *)a2 + 3);
  *(_WORD *)(a1 + 12) = *(_WORD *)(a1 + 12) & 0xE9F3 | *((_WORD *)a2 + 2) | *((_WORD *)a2 + 4) | *((_WORD *)a2 + 5);
  *(_WORD *)(a1 + 20) = *(_WORD *)(a1 + 20) & 0xFCFF | *((_WORD *)a2 + 6);
  sub_8001C3C(v13);
  if ( (int *)a1 == &USART1_SR )
    v4 = v15;
  else
    v4 = v14;
  v5 = *a2;
  v6 = 25 * v4;
  if ( (*(_WORD *)(a1 + 12) & 0x8000) != 0 )
    v7 = 2 * v5;
  else
    v7 = 4 * v5;
  v8 = v6 / v7;
  v9 = 16 * (v8 / 0x64);
  v10 = v8 - 100 * ((v8 / 0x64) & 0xFFFFFFF);
  if ( (*(_WORD *)(a1 + 12) & 0x8000) != 0 )
    v11 = ((8 * v10 + 50) / 0x64) & 7;
  else
    v11 = ((16 * v10 + 50) / 0x64) & 0xF;
  result = v9 | v11;
  *(_WORD *)(a1 + 8) = result;
  return result;
}

