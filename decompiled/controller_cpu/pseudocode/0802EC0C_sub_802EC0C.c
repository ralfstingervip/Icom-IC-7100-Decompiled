// Function: sub_802EC0C @ 0x0802EC0C
int __fastcall sub_802EC0C(unsigned int a1, unsigned int a2)
{
  int result; // r0

  result = 18;
  if ( byte_20001098 < 0 )
  {
    switch ( ((unsigned __int8)byte_20001098 >> 2) & 0x1F )
    {
      case 0:
        if ( (byte_20001098 & 1) != 0 )
        {
          result = 16;
          goto LABEL_14;
        }
        if ( (byte_20001098 & 2) == 0 )
          goto LABEL_15;
        result = 17;
        goto LABEL_14;
      case 1:
        result = (unsigned __int8)byte_20001099 >> 7;
        goto LABEL_13;
      case 2:
        if ( byte_20001099 < 0 )
          result = 3;
        else
          result = 2;
        goto LABEL_14;
      case 3:
        result = 4;
        goto LABEL_14;
      case 4:
        result = 5;
        goto LABEL_14;
      case 5:
        result = 6;
        goto LABEL_14;
      case 6:
        result = 7;
        goto LABEL_14;
      case 7:
        if ( byte_20001099 < 0 )
          result = 9;
        else
          result = 8;
        goto LABEL_14;
      case 8:
        if ( byte_20001099 < 0 )
          result = 11;
        else
          result = 10;
        goto LABEL_14;
      case 9:
        result = 12;
        goto LABEL_14;
      case 0xA:
        if ( (byte_20001098 & 1) != 0 )
        {
          result = 15;
        }
        else if ( (byte_20001098 & 2) != 0 )
        {
          result = 14;
        }
        else
        {
          result = 13;
        }
        goto LABEL_14;
      default:
LABEL_13:
        if ( result != 18 )
        {
LABEL_14:
          sub_8004596((int)&unk_802ECD0 + 8 * result, a1, a2, 0);
LABEL_15:
          result = sub_802F002(a1, a2, 42, 15);
        }
        break;
    }
  }
  return result;
}

