// Function: sub_802E2C4 @ 0x0802E2C4
__int64 __fastcall sub_802E2C4(int a1, int a2, __int64 a3)
{
  int v5; // r4
  int v6; // r5
  int *v7; // r0
  const char *v8; // r1
  _QWORD v10[3]; // [sp+0h] [bp-18h] BYREF

  v10[0] = a3;
  v5 = a3;
  sub_8030648(v10, 5);
  if ( a1 == 7 )
  {
    v6 = 4;
    switch ( a2 )
    {
      case 1:
        v7 = &dword_802E378;
        goto LABEL_10;
      case 2:
        v7 = &dword_802E380;
        goto LABEL_10;
      case 3:
        v7 = &dword_802E388;
        goto LABEL_10;
      case 4:
        v7 = &dword_802E390;
        goto LABEL_10;
      case 5:
        v7 = &dword_802E398;
        goto LABEL_10;
      case 6:
        v7 = &dword_802E3A0;
        goto LABEL_10;
      case 7:
        v7 = &dword_802E3A8;
LABEL_10:
        LODWORD(v10[0]) = *v7;
        break;
      default:
        break;
    }
  }
  else
  {
    v6 = 5;
    switch ( a2 )
    {
      case 1:
        v8 = "(Sun)";
        goto LABEL_19;
      case 2:
        v8 = "(Mon)";
        goto LABEL_19;
      case 3:
        v8 = "(Tue)";
        goto LABEL_19;
      case 4:
        v8 = "(Wed)";
        goto LABEL_19;
      case 5:
        v8 = "(Thu)";
        goto LABEL_19;
      case 6:
        v8 = "(Fri)";
        goto LABEL_19;
      case 7:
        v8 = "(Sat)";
LABEL_19:
        ((void (__fastcall *)(_QWORD *, const char *, int))loc_80306A8)(v10, v8, 5);
        break;
      default:
        break;
    }
  }
  sub_8030688(v5, v10, v6);
  return v10[0];
}

