// Function: sub_803BD58 @ 0x0803BD58
int __fastcall sub_803BD58(int a1, int a2, int a3, int a4)
{
  int result; // r0

  switch ( a2 )
  {
    case 1:
      result = sub_803C1F4(a1, a3, a4, a4);
      break;
    case 2:
      result = sub_803C704(a1, a3, a4, a4);
      break;
    case 4:
      result = sub_803C850(a1, a3, a4, a4);
      break;
    case 5:
      result = sub_803C9E0(a1, a3, a4, a4);
      break;
    case 6:
      result = sub_803CA42(a1, a3, a4, a4);
      break;
    case 7:
      result = sub_803CECC(a1, a3, a4, a4);
      break;
    case 8:
      result = sub_803D0CC(a1, a3, a4, a4);
      break;
    case 9:
      result = sub_803D1DE(a1, a3, a4, a4);
      break;
    default:
      result = a4;
      break;
  }
  return result;
}

