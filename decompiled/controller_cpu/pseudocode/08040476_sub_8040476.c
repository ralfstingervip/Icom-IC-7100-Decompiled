// Function: sub_8040476 @ 0x08040476
unsigned __int8 *__fastcall sub_8040476(unsigned __int8 *a1, int a2, int a3, int a4)
{
  if ( a2 == 1 )
    return sub_8040120(a1, a3, a4);
  if ( a3 == 1 )
    return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, 0);
  return (unsigned __int8 *)a4;
}

