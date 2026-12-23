// Function: sub_8066C2E @ 0x08066C2E
void __noreturn sub_8066C2E()
{
  while ( 1 )
  {
    sub_8030ABA();
    __disable_irq();
    sub_8066A70();
    dword_E000E280 = 0x10000000;
    __enable_irq();
    sub_8032DC8(1);
  }
}

