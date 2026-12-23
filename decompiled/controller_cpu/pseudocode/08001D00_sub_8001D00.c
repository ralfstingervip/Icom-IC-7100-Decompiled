// Function: sub_8001D00 @ 0x08001D00
int __fastcall sub_8001D00(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | dword_4002100C;
  else
    result = dword_4002100C & ~a1;
  dword_4002100C = result;
  return result;
}

