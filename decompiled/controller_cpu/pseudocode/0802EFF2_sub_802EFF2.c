// Function: sub_802EFF2 @ 0x0802EFF2
int __fastcall sub_802EFF2(unsigned int a1, unsigned int a2, unsigned int a3)
{
  if ( a3 < a1 )
    a3 = a1;
  if ( a2 > a3 )
    LOBYTE(a2) = a3;
  return (unsigned __int8)a2;
}

