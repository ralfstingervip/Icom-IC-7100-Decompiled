// Function: sub_8040DF4 @ 0x08040DF4
// positive sp value has been detected, the output may be wrong!
int __fastcall sub_8040DF4(int a1, int a2, int a3, unsigned __int8 *a4)
{
  int v4; // r4
  int v5; // r5
  int v6; // r6
  int v7; // r7
  int v8; // r8
  int v9; // r9
  unsigned __int8 *v10; // r10
  int v11; // r11
  int v12; // r1
  _DWORD v18[5]; // [sp-20h] [bp-20h] BYREF
  int v19; // [sp-Ch] [bp-Ch]
  unsigned __int8 *v20; // [sp-8h] [bp-8h]
  int v21; // [sp-4h] [bp-4h]

  while ( a4[8] )
  {
    --a4[8];
    v19 = a3;
    v20 = a4;
    a4[3] = 1;
    a4[4] = a3;
    sub_80335EA();
    a3 = v19;
    a4 = v20;
    v20[3] = 0;
  }
  if ( !*((_WORD *)a4 + 5) || (v12 = (int)*(&off_8066F70 + *((unsigned __int16 *)a4 + 5)), *(_DWORD *)(v12 + 12)) )
    JUMPOUT(0x8040C88);
  if ( a3 || a4[1] | *a4 | a4[2] || a4[7] != 1 )
  {
    __asm { SVC     1 }
    return sub_8040E68();
  }
  else
  {
    v18[0] = v4;
    v18[1] = v5;
    v18[2] = v6;
    v18[3] = v7;
    v18[4] = v8;
    v19 = v9;
    v20 = v10;
    v21 = v11;
    *(_DWORD *)(v12 + 12) = v18;
    *(_BYTE *)(v12 + 7) = 1;
    return sub_8040C7A();
  }
}

