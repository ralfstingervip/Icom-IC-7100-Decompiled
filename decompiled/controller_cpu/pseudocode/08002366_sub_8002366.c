// Function: sub_8002366 @ 0x08002366
int __fastcall sub_8002366(int result, __int16 a2)
{
  *(_WORD *)(result + 24) &= 0xF3FFu;
  *(_WORD *)(result + 24) |= a2 << 8;
  return result;
}

