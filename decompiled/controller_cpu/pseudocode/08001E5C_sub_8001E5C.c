// Function: sub_8001E5C @ 0x08001E5C
int __fastcall sub_8001E5C(int result, int a2, int a3)
{
  if ( a3 )
    *(_DWORD *)(result + 16) = a2;
  else
    *(_DWORD *)(result + 20) = a2;
  return result;
}

