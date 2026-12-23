// Function: sub_803A9DA @ 0x0803A9DA
void __fastcall sub_803A9DA(unsigned __int8 *a1)
{
  sub_802EEAC((unsigned __int8)(*a1 + 4), a1[1], (unsigned __int8)(a1[2] - 8));
  sub_802EEAC((unsigned __int8)(*a1 + 4), (unsigned __int8)(a1[1] + 1), (unsigned __int8)(a1[2] - 8));
  sub_802F0FA(*a1, (unsigned __int8)(a1[1] + 4), (unsigned __int8)(a1[3] - 8));
  sub_802F0FA((unsigned __int8)(*a1 + 1), (unsigned __int8)(a1[1] + 4), (unsigned __int8)(a1[3] - 8));
  sub_802EEAC((unsigned __int8)(*a1 + 4), (unsigned __int8)(a1[3] + a1[1] - 2), (unsigned __int8)(a1[2] - 8));
  sub_802EEAC((unsigned __int8)(*a1 + 4), (unsigned __int8)(a1[3] + a1[1] - 1), (unsigned __int8)(a1[2] - 8));
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 2), (unsigned __int8)(a1[1] + 4), (unsigned __int8)(a1[3] - 8));
  JUMPOUT(0x803A9C8);
}

