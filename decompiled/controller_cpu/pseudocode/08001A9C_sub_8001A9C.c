// Function: sub_8001A9C @ 0x08001A9C
int __fastcall sub_8001A9C(unsigned __int8 a1)
{
  sub_8001E5C(&GPIOE_CRL, 2048, a1 >> 7);
  sub_8001E5C(&GPIOE_CRL, 4096, (a1 >> 6) & 1);
  sub_8001E5C(&GPIOE_CRL, 0x2000, (a1 >> 5) & 1);
  return sub_8001E5C(&GPIOE_CRL, 0x4000, (a1 >> 4) & 1);
}

