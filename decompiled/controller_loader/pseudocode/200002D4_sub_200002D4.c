// Function: sub_200002D4 @ 0x200002D4
int __fastcall sub_200002D4(int result, __int16 a2)
{
  *(_WORD *)(result + 4) = a2 & 0x1FF;
  return result;
}

