// Function: sub_8004F70 @ 0x08004F70
int __fastcall sub_8004F70(unsigned __int8 *a1, _BYTE *a2, int a3, int a4, char a5)
{
  unsigned int v8; // r0
  unsigned int v9; // r9
  int v10; // r8
  bool v11; // zf
  int v12; // r0
  int result; // r0
  _BYTE v14[4]; // [sp+10h] [bp-28h] BYREF
  unsigned __int8 v15[4]; // [sp+14h] [bp-24h] BYREF
  int v16; // [sp+18h] [bp-20h]

  v8 = sub_80048F2(a1);
  v9 = v8;
  if ( a4 )
    v10 = 2;
  else
    v10 = 1;
  sub_80055A4(v15, 11, v8, v14);
  v11 = v9 == 0xFFFF;
  if ( v9 != 0xFFFF )
    v11 = v16 == 0;
  if ( !v11 )
  {
    LOBYTE(v12) = 0;
    if ( a3 < 0 )
    {
      v12 = -a3;
      LOBYTE(a3) = 0;
    }
    sub_80045D4(v15, (unsigned __int8)*a2, (unsigned __int8)a3, 0, 0, v12, a4, a5);
  }
  result = (unsigned __int8)*a2 + v10 * (v14[0] + v15[0]);
  *a2 = result;
  return result;
}

