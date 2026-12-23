// Function: sub_806011C @ 0x0806011C
int __fastcall sub_806011C(char a1, unsigned int a2, int a3)
{
  int v3; // r4
  unsigned int v4; // r4
  bool v5; // cf
  unsigned int v6; // r4
  int v7; // r4

  v3 = *(unsigned __int8 *)(a3 + 2);
  if ( v3 == 1 )
  {
    if ( byte_200010DC == 10 )
    {
      v4 = (unsigned __int8)(a1 + 103);
      v5 = v4 >= 0x2F;
      if ( v4 < 0x2F )
        v5 = a2 - 57 >= 0x19;
      if ( v5 )
      {
        v6 = 68;
        goto LABEL_19;
      }
      goto LABEL_13;
    }
LABEL_10:
    v6 = 48;
    goto LABEL_19;
  }
  if ( v3 == 2 )
    goto LABEL_10;
  if ( byte_200010DC )
  {
    if ( byte_200010DC != 3 )
    {
LABEL_13:
      v6 = 88;
      goto LABEL_19;
    }
    v7 = HIBYTE(word_200010FF);
  }
  else
  {
    v7 = (unsigned __int8)byte_200010F6;
  }
  if ( v7 )
    v6 = 90;
  else
    v6 = 98;
LABEL_19:
  if ( a2 >= v6 )
    JUMPOUT(0x80601D0);
  return sub_8060710();
}

