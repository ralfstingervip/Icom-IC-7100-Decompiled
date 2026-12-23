// Function: sub_802F2E2 @ 0x0802F2E2
unsigned int __fastcall sub_802F2E2(int a1, signed __int8 a2)
{
  int v3; // r6
  int v4; // r0
  int v6; // [sp+Ch] [bp-14h] BYREF

  v6 = a1;
  if ( byte_2000104D < 0 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
      v3 = 8;
    else
      v3 = 7;
  }
  else
  {
    v3 = 3;
  }
  v4 = sub_802FD28(byte_20001085, 16);
  if ( (unsigned __int8)sub_802FD98(v3, byte_20001085, v4, 0, 0, 0) < 0x8Eu )
    return sub_8004BA0(v3, byte_20001085, 16, &v6, a2, 0);
  else
    return sub_802FFD2(v3, byte_20001085, 16, 199, a2, 0);
}

