// Function: sub_8002332 @ 0x08002332
int __fastcall sub_8002332(int result, __int16 a2)
{
  *(_WORD *)(result + 8) &= 0xFFF8u;
  *(_WORD *)(result + 8) |= a2;
  return result;
}

