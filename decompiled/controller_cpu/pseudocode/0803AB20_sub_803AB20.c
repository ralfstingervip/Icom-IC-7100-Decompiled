// Function: sub_803AB20 @ 0x0803AB20
unsigned int __fastcall sub_803AB20(_BYTE *a1)
{
  sub_802F0FA((unsigned __int8)(*a1 + 1), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
  sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[1] + 1), (unsigned __int8)(a1[2] - 10));
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 3), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 2), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
  sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[3] + a1[1] - 3), (unsigned __int8)(a1[2] - 10));
  return sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[3] + a1[1] - 2), (unsigned __int8)(a1[2] - 10));
}

