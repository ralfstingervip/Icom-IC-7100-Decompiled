// Function: sub_8001136 @ 0x08001136
int __fastcall sub_8001136(int a1)
{
  int result; // r0

  sub_8001A30(&USART3_SR, a1);
  do
    result = sub_8001A40(&USART3_SR, 64);
  while ( !result );
  return result;
}

