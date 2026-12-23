// Function: sub_80018A0 @ 0x080018A0
int __fastcall sub_80018A0(int *a1)
{
  int v2; // r0
  int v3; // [sp+0h] [bp-8h]

  if ( a1 == &USART1_SR )
  {
    sub_8001D00(0x4000, 1);
    return sub_8001D00(0x4000, 0);
  }
  if ( a1 == &USART2_SR )
  {
    sub_8001D12(0x20000, 1);
    v2 = 0x20000;
  }
  else if ( a1 == &USART3_SR )
  {
    sub_8001D12(0x40000, 1);
    v2 = 0x40000;
  }
  else if ( a1 == &UART4_SR )
  {
    sub_8001D12(0x80000, 1);
    v2 = 0x80000;
  }
  else
  {
    if ( a1 != &UART5_SR )
      return v3;
    sub_8001D12(0x100000, 1);
    v2 = 0x100000;
  }
  return sub_8001D12(v2, 0);
}

