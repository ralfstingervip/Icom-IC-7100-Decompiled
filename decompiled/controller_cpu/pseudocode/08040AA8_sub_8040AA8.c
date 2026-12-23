// Function: sub_8040AA8 @ 0x08040AA8
int __fastcall sub_8040AA8(int *a1)
{
  int v1; // r3
  int v2; // r3
  int v3; // r5
  int result; // r0
  char *v5; // r4

  v1 = ~*a1;
  if ( *((_BYTE *)a1 + 6) )
  {
    EXTI_IMR &= v1;
    dword_40010404 &= ~*a1;
    *(int *)((char *)&EXTI_IMR + *((char *)a1 + 4)) |= *a1;
    dword_40010408 &= ~*a1;
    dword_4001040C &= ~*a1;
    v2 = *((char *)a1 + 5);
    v3 = *a1;
    if ( v2 == 16 )
    {
      dword_40010408 |= v3;
      result = *a1 | dword_4001040C;
      dword_4001040C = result;
      return result;
    }
    v5 = (char *)&EXTI_IMR + v2;
    result = *(int *)((char *)&EXTI_IMR + v2) | v3;
  }
  else
  {
    v5 = (char *)&EXTI_IMR + *((char *)a1 + 4);
    result = *(_DWORD *)v5 & v1;
  }
  *(_DWORD *)v5 = result;
  return result;
}

