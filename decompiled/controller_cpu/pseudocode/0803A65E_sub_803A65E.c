// Function: sub_803A65E @ 0x0803A65E
void __fastcall sub_803A65E(unsigned __int8 *a1, unsigned __int8 *a2, char a3, unsigned int a4, unsigned __int8 a5)
{
  bool v9; // zf
  int v10; // r0
  int v11; // r0
  int v12; // r1
  unsigned __int8 v13[28]; // [sp+14h] [bp-1Ch] BYREF

  v13[0] = 0;
  v9 = a1 == 0;
  if ( a1 )
    v9 = a2 == 0;
  if ( v9 )
LABEL_12:
    JUMPOUT(0x803F88A);
  v10 = a2[9];
  if ( v10 == 1 )
  {
    v11 = *a1 + (a1[2] >> 1) - ((unsigned int)sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0) >> 1);
  }
  else
  {
    if ( v10 != 2 )
    {
LABEL_10:
      LOBYTE(v11) = *a1;
      goto LABEL_11;
    }
    v11 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
    v12 = a1[2];
    if ( v12 < v11 )
    {
      a2[9] = 0;
      goto LABEL_10;
    }
    LOBYTE(v11) = v12 + *a1 - v11;
  }
LABEL_11:
  v13[0] = v11;
  sub_80050A6(*a2, *((char **)a2 + 1), a2[8], v13, a1[1], a4, a5, a1[2], a3);
  goto LABEL_12;
}

