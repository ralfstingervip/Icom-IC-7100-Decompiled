// Function: sub_803A99A @ 0x0803A99A
unsigned int __fastcall sub_803A99A(unsigned __int8 *a1)
{
  sub_802EEAC(*a1, a1[1], a1[2]);
  sub_802F0FA(*a1, a1[1], a1[3]);
  sub_802EEAC(*a1, (unsigned __int8)(a1[3] + a1[1] - 1), a1[2]);
  return sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 1), a1[1], a1[3]);
}

