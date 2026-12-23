// Function: sub_80019D4 @ 0x080019D4
int __fastcall sub_80019D4(int result)
{
  *(_DWORD *)result = 9600;
  *(_WORD *)(result + 4) = 0;
  *(_WORD *)(result + 6) = 0;
  *(_WORD *)(result + 8) = 0;
  *(_WORD *)(result + 10) = 12;
  *(_WORD *)(result + 12) = 0;
  return result;
}

