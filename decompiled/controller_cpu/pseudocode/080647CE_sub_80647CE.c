// Function: sub_80647CE @ 0x080647CE
int sub_80647CE()
{
  int result; // r0
  int v1; // [sp+0h] [bp-28h] BYREF

  result = (unsigned __int8)byte_200017B4[0];
  if ( byte_200017B4[0] == 1 )
  {
    while ( 1 )
    {
      do
        sub_80409A8(0xAu, &v1);
      while ( v1 == 1 );
      if ( v1 != 2 )
        sub_800151A();
    }
  }
  return result;
}

