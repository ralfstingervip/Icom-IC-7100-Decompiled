// Function: sub_80048B4 @ 0x080048B4
int __fastcall sub_80048B4(char *a1, _BYTE *a2, unsigned int a3)
{
  unsigned __int8 v6; // r7
  unsigned __int8 v7; // r4
  char v8; // t1

  v6 = 0;
  v7 = 0;
  if ( a3 < 0x4A && a3 )
  {
    do
    {
      v8 = *a1++;
      *a2 = v8;
      ++v6;
      if ( sub_8030650(a2) )
      {
        *a2 = 16;
        ++a1;
        ++v6;
      }
      ++a2;
      ++v7;
    }
    while ( v6 < a3 );
  }
  return v7;
}

