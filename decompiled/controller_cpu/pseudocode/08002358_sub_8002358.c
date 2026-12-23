// Function: sub_8002358 @ 0x08002358
int __fastcall sub_8002358(int result, __int16 a2)
{
  *(_WORD *)(result + 24) &= 0xFFF3u;
  *(_WORD *)(result + 24) |= a2;
  return result;
}

