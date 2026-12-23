// Function: sub_8001174 @ 0x08001174
int __fastcall sub_8001174(unsigned __int8 *a1, unsigned __int8 *a2, _BYTE *a3)
{
  int v6; // r5
  unsigned __int8 v7; // r0
  unsigned int v8; // r1
  int v9; // r0
  bool v10; // zf
  bool v11; // zf
  unsigned __int8 v12; // r1
  unsigned __int8 v13; // r1

  v6 = 1;
  while ( !sub_8001A40(&USART3_SR, 32) )
    ;
  v7 = sub_8001A38(&USART3_SR);
  if ( v7 == 254 )
  {
    *a2 = 1;
    *a3 = 0;
    return v6;
  }
  v8 = *a2;
  if ( v7 == 253 )
  {
    if ( v8 >= 2 && !*a3 )
    {
      v9 = *a1;
      if ( v9 == 240 )
      {
        sub_8001136(254);
        sub_8001136(241);
        sub_8001136(253);
        sub_8001136(254);
        sub_8001136(0);
        sub_8001136(3);
        sub_8001136(253);
      }
      else
      {
        v10 = v9 == 0;
        if ( !*a1 )
          v10 = a1[1] == 1;
        if ( v10 )
        {
          sub_8001A9C(a1[2]);
          v6 = 0;
        }
        else
        {
          v11 = v9 == 0;
          if ( !*a1 )
            v11 = a1[1] == 4;
          if ( v11 && v8 >= 3 )
            sub_8001B60(a1[3]);
        }
      }
    }
    goto LABEL_29;
  }
  if ( v7 == 255 )
  {
    if ( !*a2 )
      return v6;
    if ( *a3 != 1 )
    {
      *a3 = 1;
      return v6;
    }
LABEL_29:
    *a2 = 0;
    return v6;
  }
  if ( *a2 )
  {
    if ( v8 < 0xA )
    {
      if ( *a3 != 1 )
      {
        v13 = v8 + 1;
        *a2 = v13;
        a1[v13 - 2] = v7;
        return v6;
      }
      if ( (unsigned int)v7 - 13 < 3 )
      {
        *a3 = 0;
        v12 = *a2 + 1;
        *a2 = v12;
        a1[v12 - 2] = v7 - 16;
        return v6;
      }
    }
    goto LABEL_29;
  }
  *a1 = a1[1];
  a1[1] = a1[2];
  a1[2] = a1[3];
  a1[3] = a1[4];
  a1[4] = a1[5];
  a1[5] = a1[6];
  a1[6] = a1[7];
  a1[7] = a1[8];
  a1[8] = v7;
  if ( !sub_8001118(a1, "ICOM3393F", 9) )
  {
    v6 = 2;
    sub_8001136(85);
  }
  return v6;
}

