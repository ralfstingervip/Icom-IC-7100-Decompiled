// Function: sub_803E606 @ 0x0803E606
unsigned int __fastcall sub_803E606(char a1, char a2, int a3)
{
  int v5; // r6
  int v6; // r9
  char *v7; // r5
  int v8; // r8
  unsigned __int8 v9; // r7
  unsigned int v10; // r0
  unsigned int v11; // r1
  int v12; // r10
  unsigned int v13; // r0
  unsigned int v14; // r1
  int v15; // r10
  int v17; // [sp+0h] [bp-28h]
  int v18; // [sp+0h] [bp-28h]

  v5 = a3 - 1 - (unsigned __int8)byte_20001103;
  v6 = 0;
  v7 = &byte_20001103;
  v8 = 52;
  do
  {
    v9 = v6 + a1;
    v10 = (unsigned __int8)*v7;
    v11 = (unsigned __int8)v7[1];
    if ( v11 >= v10 )
    {
      v13 = (unsigned __int8)v7[1];
      v14 = (unsigned __int8)*v7;
      if ( v14 >= v13 )
      {
        sub_802EEAC(v9, (unsigned __int8)(v5 + a2), 1);
        ++v6;
      }
      else
      {
        v15 = v14 + v5 - v13;
        v18 = (v15 + v5) / 2;
        do
          sub_802EEAC(v9, (unsigned __int8)(v5-- + a2), 1);
        while ( v18 < v5 );
        ++v6;
        for ( ; v15 < v5; --v5 )
          sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
      }
    }
    else
    {
      v12 = v10 + v5 - v11;
      v17 = (v12 + v5) / 2;
      do
        sub_802EEAC(v9, (unsigned __int8)(v5++ + a2), 1);
      while ( v5 < v17 );
      ++v6;
      for ( ; v5 < v12; ++v5 )
        sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
    }
    ++v7;
    --v8;
  }
  while ( v8 );
  return sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
}

