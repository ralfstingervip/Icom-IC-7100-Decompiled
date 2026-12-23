// Function: sub_8001A30 @ 0x08001A30
int __fastcall sub_8001A30(int result, __int16 a2)
{
  *(_WORD *)(result + 4) = a2 & 0x1FF;
  return result;
}

