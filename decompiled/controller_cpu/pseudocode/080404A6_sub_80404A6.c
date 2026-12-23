// Function: sub_80404A6 @ 0x080404A6
char *__fastcall sub_80404A6(char *result, char *a2, bool *a3)
{
  char v3; // r1
  char v4; // r4
  int v5; // r1

  if ( (byte_2000104D & 0x40) == 0 )
  {
    if ( !a2 )
      goto LABEL_18;
    if ( (byte_2000104D & 0x80) == 0 )
    {
      v4 = 3;
LABEL_17:
      *a2 = v4;
      goto LABEL_18;
    }
LABEL_16:
    v4 = 7;
    goto LABEL_17;
  }
  if ( (byte_2000104D & 0x80) == 0 )
  {
    if ( a2 )
      *a2 = 3;
    if ( a3 )
    {
      *a3 = 0;
LABEL_7:
      if ( !result )
        return result;
      v3 = 3;
      goto LABEL_9;
    }
    return result;
  }
  if ( a2 )
    goto LABEL_16;
LABEL_18:
  if ( a3 )
  {
    v5 = ((unsigned __int8)byte_2000104D >> 6) & 1;
    *a3 = (byte_2000104D & 0x40) != 0;
    if ( v5 != 1 )
      goto LABEL_7;
    if ( result )
    {
      v3 = 7;
LABEL_9:
      *result = v3;
    }
  }
  return result;
}

