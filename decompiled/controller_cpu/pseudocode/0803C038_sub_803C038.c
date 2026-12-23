// Function: sub_803C038 @ 0x0803C038
int sub_803C038()
{
  int v0; // r0
  int result; // r0

  v0 = (unsigned __int8)byte_20001293;
  if ( (unsigned __int8)byte_20001293 >= 0x89u )
    v0 = 136;
  result = byte_8062CA5[16 * v0];
  switch ( result )
  {
    case 0:
      result = sub_803DAAE();
      break;
    case 1:
      result = sub_803DCB4();
      break;
    case 2:
      result = sub_803DFB6();
      break;
    case 3:
      result = sub_803DB9E();
      break;
    case 4:
      result = sub_803DDD0();
      break;
    case 5:
      result = sub_803DEE4();
      break;
    default:
      return result;
  }
  return result;
}

