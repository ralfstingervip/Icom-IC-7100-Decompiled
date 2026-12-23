// Function: sub_8040E7C @ 0x08040E7C
int __fastcall sub_8040E7C(char a1)
{
  int result; // r0

  result = a1 & 1;
  __asm { MSR.W   PRIMASK, R0 }
  return result;
}

