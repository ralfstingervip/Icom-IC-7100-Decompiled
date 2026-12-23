// Function: sub_8001D12 @ 0x08001D12
int __fastcall sub_8001D12(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | dword_40021010;
  else
    result = dword_40021010 & ~a1;
  dword_40021010 = result;
  return result;
}

