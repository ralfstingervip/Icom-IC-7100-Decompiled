// Function: sub_80401BC @ 0x080401BC
__int64 __fastcall sub_80401BC(unsigned int a1, int a2, int a3, int a4, unsigned __int16 a5, int a6)
{
  int v10; // r2
  int v11; // r3
  unsigned __int8 v13[40]; // [sp+0h] [bp-28h] BYREF

  sub_803C078(0, 0, (int)&unk_804C024, 0);
  *(_DWORD *)v13 = 246808585;
  sub_803A48C(v13, 21, v10, v11);
  sub_803E360(a1, a2, a6);
  if ( a3 == 2 )
  {
    if ( !byte_2000106D )
      goto LABEL_6;
    goto LABEL_5;
  }
  if ( a3 == 1 )
LABEL_5:
    sub_80402C2(a5, a4);
LABEL_6:
  sub_803C078(0xBFu, 0, (int)&unk_804C02C, 0);
  return *(_QWORD *)v13;
}

