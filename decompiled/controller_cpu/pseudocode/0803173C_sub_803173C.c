// Function: sub_803173C @ 0x0803173C
int __fastcall sub_803173C(int result, int a2)
{
  char *v2; // r2
  char *v3; // r3
  char *v4; // r4
  unsigned int v5; // r6
  int v6; // r7
  int v7; // r12
  _BYTE *v8; // r6
  bool v9; // zf

  v2 = &byte_20001E04[result];
  v3 = &byte_20001E04[result + 12];
  v4 = (char *)&unk_8031AD0 + 12 * result;
  do
  {
    v5 = (unsigned __int8)*v2;
    v6 = 0;
    if ( v5 < 0xE6 )
    {
      if ( v5 < 0xB9 )
      {
        if ( v5 < 0x74 )
        {
          if ( v5 < 0x35 )
          {
            v6 = 4;
            v7 = 25;
          }
          else
          {
            v6 = 3;
            v7 = 72;
          }
        }
        else
        {
          v6 = 2;
          v7 = 141;
        }
      }
      else
      {
        v6 = 1;
        v7 = 204;
      }
      if ( v7 < (int)v5 )
        v6 = 255;
    }
    v8 = (_BYTE *)(unsigned __int8)*v3;
    *v3 = v6;
    if ( (_BYTE *)v6 == v8 )
    {
      v9 = v6 == 255;
      if ( v6 != 255 )
      {
        v8 = *(_BYTE **)v4;
        v9 = *(_DWORD *)v4 == 0;
      }
      if ( !v9 )
        **(_BYTE **)v4 = *v8 & v4[4] | v4[v6 + 5];
    }
    result = (unsigned __int8)(result + 1);
    v4 += 12;
    ++v3;
    ++v2;
  }
  while ( a2 >= result );
  return result;
}

