// Function: sub_8060814 @ 0x08060814
int __fastcall sub_8060814(int a1, int a2, int a3, _BYTE *a4)
{
  int v5; // r3
  int result; // r0
  int v7; // r3
  void *v8; // r2

  v5 = *(unsigned __int8 *)(a3 + 1);
  *a4 = v5;
  switch ( v5 )
  {
    case 0:
    case 3:
      result = sub_80608E0(a1, a2, a4);
      break;
    case 1:
      result = sub_8060956(a1, a2, a3, a4);
      break;
    case 2:
      result = sub_8060992(a1, a2, a3, a4);
      break;
    case 4:
      result = sub_8060932(a1, a2, a3, a4);
      break;
    case 5:
      result = sub_80609F6(a1, a2, a3, a4);
      break;
    case 6:
      v7 = 2;
      v8 = &unk_8061094;
      goto LABEL_13;
    case 7:
      result = sub_80609C6(a1, a2, a3, a4);
      break;
    case 8:
      result = sub_8060A1A(a1, a2, a3, a4);
      break;
    case 9:
      result = sub_8060B3A(a1, a2, a3, a4);
      break;
    case 10:
      result = sub_8060AAA(a1, a2, a3, a4);
      break;
    case 11:
      result = sub_8060A62(a1, a2, a3, a4);
      break;
    case 12:
      v7 = 5;
      v8 = &unk_80610A0;
LABEL_13:
      result = sub_8060D34(a1, a2, v8, v7);
      if ( result != 255 )
        a4[1] = result;
      break;
    case 13:
      result = sub_8060A3E(a1, a2, a3, a4);
      break;
    case 14:
      result = sub_8060B16(a1, a2, a3, a4);
      break;
    case 15:
      result = sub_8060A86(a1, a2, a3, a4);
      break;
    case 16:
      result = sub_8060AF2(a1, a2, a3, a4);
      break;
    case 17:
      result = sub_8060B74(a1, a2, a3, a4);
      break;
    case 18:
      result = sub_8060C04(a1, a2, a3, a4);
      break;
    case 19:
      result = sub_8060C28(a1, a2, a3, a4);
      break;
    default:
      result = 255;
      *a4 = -1;
      break;
  }
  return result;
}

