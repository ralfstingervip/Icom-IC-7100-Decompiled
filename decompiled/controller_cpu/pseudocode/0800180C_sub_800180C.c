// Function: sub_800180C @ 0x0800180C
int __fastcall sub_800180C(int a1, int a2)
{
  int v4; // r5
  unsigned int v5; // r6
  int *v6; // r0
  int v7; // t1

  v4 = 0;
  ((void (__fastcall *)(int))loc_80016CC)(dword_2000080C);
  sub_800175E(52);
  v5 = a2 + 1;
  while ( 2 )
  {
    v5 -= 2048;
    v6 = (int *)v5;
    while ( 1 )
    {
      v7 = *v6++;
      if ( v7 != -1 )
        break;
      if ( (int *)(v5 + 2048) == v6 )
        goto LABEL_5;
    }
    if ( sub_80016F0(v5) != 4 )
    {
      v4 = 1;
      break;
    }
LABEL_5:
    if ( a1 != v5 )
      continue;
    break;
  }
  sub_80016DC();
  return v4;
}

