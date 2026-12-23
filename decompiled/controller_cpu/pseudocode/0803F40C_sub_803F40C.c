// Function: sub_803F40C @ 0x0803F40C
unsigned int __fastcall sub_803F40C(unsigned int a1, int a2, char a3, _BYTE *a4, char *a5, char *a6)
{
  int v7; // [sp+0h] [bp-10h]
  int v8; // [sp+0h] [bp-10h]

  if ( a1 == 1 )
  {
    sub_803E6F2(a2, a3, a4, a5, a6);
    return v7;
  }
  else if ( a1 )
  {
    if ( a1 == 3 )
    {
      return sub_803EC18(a2, a3, (int)a6);
    }
    else if ( a1 >= 3 )
    {
      if ( a1 == 5 )
      {
        return sub_803F338(a2, a3, (int)a6);
      }
      else if ( a1 >= 5 )
      {
        return (unsigned int)a4;
      }
      else
      {
        return sub_803EEA4(a2, a3, a6);
      }
    }
    else
    {
      sub_803E930(a2, a3, a4, a5, (int)a6);
      return v8;
    }
  }
  else
  {
    return (unsigned int)a4;
  }
}

