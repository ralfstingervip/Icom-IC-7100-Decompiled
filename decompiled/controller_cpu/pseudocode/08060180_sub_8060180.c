// Function: sub_8060180 @ 0x08060180
int __fastcall sub_8060180(int a1, unsigned int a2, int a3)
{
  int v3; // r4
  unsigned int v4; // r4
  int v5; // r4

  v3 = *(unsigned __int8 *)(a3 + 2);
  if ( v3 == 1 )
  {
    if ( byte_200010DC == 10 )
    {
      v4 = 68;
      goto LABEL_15;
    }
    goto LABEL_6;
  }
  if ( v3 == 2 )
  {
LABEL_6:
    v4 = 48;
    goto LABEL_15;
  }
  if ( !byte_200010DC )
  {
    v5 = (unsigned __int8)byte_200010F6;
    goto LABEL_12;
  }
  if ( byte_200010DC == 3 )
  {
    v5 = HIBYTE(word_200010FF);
LABEL_12:
    if ( v5 )
      v4 = 90;
    else
      v4 = 98;
    goto LABEL_15;
  }
  v4 = 88;
LABEL_15:
  if ( a2 >= v4 )
    return sub_8060814();
  else
    return sub_8060786();
}

