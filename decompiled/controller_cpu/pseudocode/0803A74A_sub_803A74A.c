// Function: sub_803A74A @ 0x0803A74A
unsigned __int8 *__fastcall sub_803A74A(unsigned __int8 *a1, int *a2, int a3, int a4)
{
  bool v4; // zf

  v4 = a1 == 0;
  if ( a1 )
    v4 = a2 == 0;
  if ( v4 )
    return (unsigned __int8 *)a4;
  else
    return sub_8004596(*a2, *a1, a1[1], a3);
}

