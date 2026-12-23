// Function: sub_800230E @ 0x0800230E
int __fastcall sub_800230E(int result, __int16 a2)
{
  *(_WORD *)(result + 28) = *(_WORD *)(result + 28) & 0xF7FF | (a2 << 8);
  return result;
}

