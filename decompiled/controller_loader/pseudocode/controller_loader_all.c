// ============================================================================
// Hex-Rays Decompiled Pseudocode: controller_loader
// Total Functions Attempted: 21
// ============================================================================

// Function: sub_2000000C @ 0x2000000C
int __fastcall sub_2000000C(int a1)
{
  int *v1; // r4
  int result; // r0

  v1 = off_200002B4[0];
  sub_200002D4(off_200002B4[0], a1);
  do
    result = sub_200002E4(v1, 64);
  while ( !result );
  return result;
}


// Function: sub_20000026 @ 0x20000026
int __fastcall sub_20000026(int a1)
{
  int *v1; // r4
  int result; // r0

  v1 = off_200002B8;
  *(_WORD *)off_200002B8 &= ~4u;
  sub_2000000C(a1);
  result = *(unsigned __int16 *)v1 | 4;
  *(_WORD *)v1 = result;
  return result;
}


// Function: sub_20000042 @ 0x20000042
void __noreturn sub_20000042()
{
  sub_20000026(69);
  sub_20000026(82);
  sub_20000026(82);
  sub_20000026(79);
  sub_20000026(82);
  while ( 1 )
    ;
}


// Function: sub_20000064 @ 0x20000064
int sub_20000064()
{
  int *v0; // r4

  v0 = off_200002B4[0];
  while ( !sub_200002E4(v0, 32) )
    ;
  return (unsigned __int8)sub_200002DC(v0);
}


// Function: sub_2000007E @ 0x2000007E
int __fastcall sub_2000007E(unsigned __int8 *a1)
{
  unsigned __int16 *v1; // r4
  unsigned int v2; // r0
  unsigned int v3; // r5
  int v4; // r6
  int v5; // r7
  int v6; // t1

  v1 = (unsigned __int16 *)(a1 + 4);
  v2 = a1[3] + (a1[2] << 8) + (a1[1] << 16);
  v3 = v2 + 0x8000000;
  if ( v2 < 0x1000 )
    return 4;
  sub_200002F4();
  sub_20000374(52);
  v5 = 64;
  do
  {
    v6 = *v1++;
    v4 = sub_20000318(v3, v6);
    if ( v4 != 4 )
      break;
    v3 += 2;
    --v5;
  }
  while ( v5 );
  sub_20000304();
  return v4;
}


// Function: sub_200000C8 @ 0x200000C8
int __fastcall sub_200000C8(int a1, unsigned __int8 *a2, unsigned __int8 *a3)
{
  int v4; // r2
  unsigned int v5; // r3
  int v6; // r5
  unsigned __int8 *v7; // r6
  unsigned __int8 *v8; // r1
  unsigned __int8 *v9; // r6
  int v10; // r7
  int v11; // t1
  unsigned __int8 *v12; // r1
  int v13; // t1
  unsigned __int8 *v14; // r6
  int v15; // r7
  int v16; // t1
  unsigned __int8 *v17; // r1
  int v18; // t1
  bool v19; // zf
  int v20; // r7
  int v21; // t1
  int v22; // t1
  int v23; // r7
  int v24; // t1
  int v25; // t1
  unsigned __int8 *v26; // r6
  int v27; // r7
  int v28; // t1
  unsigned __int8 *v29; // r1
  int v30; // t1
  bool v31; // zf
  int v32; // r7
  int v33; // t1
  int v34; // t1
  int v35; // r7
  int v36; // t1
  int v37; // t1
  bool v38; // zf
  int v39; // r7
  int v40; // t1
  int v41; // t1

  v4 = 0;
  v5 = a2[3] + (a2[2] << 8) + (a2[1] << 16) + 0x8000000;
  v6 = 0;
  v7 = (unsigned __int8 *)v5;
  v8 = a2 + 4;
  while ( 1 )
  {
    v11 = *v7;
    v9 = v7 + 1;
    v10 = v11;
    v13 = *v8;
    v12 = v8 + 1;
    if ( v13 != v10 )
      break;
    v16 = *v9;
    v14 = v9 + 1;
    v15 = v16;
    v18 = *v12;
    v17 = v12 + 1;
    v19 = v18 == v15;
    if ( v18 == v15 )
    {
      v21 = *v14++;
      v20 = v21;
      v22 = *v17++;
      v19 = v22 == v20;
    }
    if ( v19 )
    {
      v24 = *v14++;
      v23 = v24;
      v25 = *v17++;
      v19 = v25 == v23;
    }
    if ( !v19 )
      break;
    v28 = *v14;
    v26 = v14 + 1;
    v27 = v28;
    v30 = *v17;
    v29 = v17 + 1;
    v31 = v30 == v27;
    if ( v30 == v27 )
    {
      v33 = *v26++;
      v32 = v33;
      v34 = *v29++;
      v31 = v34 == v32;
    }
    if ( !v31 )
      break;
    v36 = *v26;
    v7 = v26 + 1;
    v35 = v36;
    v37 = *v29;
    v8 = v29 + 1;
    v38 = v37 == v35;
    if ( v37 == v35 )
    {
      v40 = *v7++;
      v39 = v40;
      v41 = *v8++;
      v38 = v41 == v39;
    }
    if ( !v38 )
      break;
    v6 += 8;
    if ( v6 >= 128 )
      goto LABEL_19;
  }
  *a3 = 1;
LABEL_19:
  if ( v5 >= (unsigned int)off_200002BC )
  {
    if ( *a3 )
      (*(void (**)(void))(a1 + 2048))();
    return *a3;
  }
  return v4;
}


// Function: sub_20000168 @ 0x20000168
int __fastcall sub_20000168(int result, unsigned __int8 *a2, int a3, unsigned __int8 *a4)
{
  int v4; // r4
  int v5; // r0
  int v6; // r0
  unsigned __int8 *v7; // r2
  __int16 v8; // t1
  bool v9; // zf

  v4 = *a2;
  if ( *a2 )
  {
    if ( v4 == 1 )
    {
      if ( a3 == 4 )
      {
        LOWORD(v6) = 0;
        v7 = (_BYTE *)&unk_8000000;
        do
        {
          v8 = *v7++;
          v6 = (unsigned __int16)(v8 + v6);
        }
        while ( v7 < (unsigned __int8 *)off_200002C0 );
        if ( a2[2] + (a2[1] << 8) == v6 )
        {
          v5 = 251;
          return sub_20000026(v5);
        }
LABEL_11:
        sub_20000026(250);
        sub_20000042();
      }
    }
    else if ( v4 == 8 )
    {
      if ( a3 == 133 )
      {
        if ( sub_200000C8(result, a2, a4) )
          v5 = 250;
        else
          v5 = 251;
        return sub_20000026(v5);
      }
    }
    else
    {
      v9 = v4 == 15;
      if ( v4 == 15 )
        v9 = a3 == 3;
      if ( v9 )
      {
        result = a2[1];
        if ( result == 1 )
        {
          sub_20000026(69);
          sub_20000026(88);
          sub_20000026(73);
          sub_20000026(84);
          sub_20000026(32);
          __dsb(0xFu);
          *off_200002C4 = *off_200002C4 & 0x700 | dword_200002C8;
          __dsb(0xFu);
          while ( 1 )
            ;
        }
        if ( !a2[1] )
        {
          sub_20000026(82);
          sub_20000026(69);
          sub_20000026(83);
          sub_20000026(69);
          v5 = 84;
          return sub_20000026(v5);
        }
      }
    }
  }
  else if ( a3 == 133 )
  {
    if ( sub_2000007E(a2) == 4 )
    {
      v5 = 251;
      return sub_20000026(v5);
    }
    goto LABEL_11;
  }
  return result;
}


// Function: Loader_Main @ 0x2000023A
void __noreturn Loader_Main()
{
  unsigned __int8 v0; // r5
  int v1; // r6
  _UNKNOWN **v2; // r4
  char v3; // r0
  char v4; // r3
  int v5; // r0
  unsigned __int8 v6[4]; // [sp+0h] [bp-98h] BYREF
  unsigned __int8 v7[148]; // [sp+4h] [bp-94h] BYREF

  v6[0] = 0;
  v0 = 1;
  v1 = 0;
  v2 = off_200002CC[0];
  while ( 1 )
  {
    v3 = sub_20000064();
    v4 = *((_BYTE *)v2 + 3074);
    v5 = (unsigned __int8)(v3 ^ (v4 + *((_BYTE *)v2 + 3073)));
    *((_BYTE *)v2 + 3073) = v5;
    *((_BYTE *)v2 + 3074) = v4 + 1;
    switch ( v5 )
    {
      case 254:
        goto LABEL_2;
      case 253:
        if ( v0 >= 2u )
        {
          sub_20000168((int)v2, v7, v0, v6);
LABEL_2:
          v0 = 1;
          v1 = 0;
        }
        break;
      case 255:
        v1 = 1;
        break;
      default:
        if ( v0 < 0x85u )
        {
          if ( v1 )
            LOBYTE(v5) = v5 | 0xF0;
          v1 = 0;
          v7[v0++ - 1] = v5;
        }
        else
        {
          v0 = 1;
        }
        break;
    }
  }
}


// Function: sub_200002AE @ 0x200002AE
void __noreturn sub_200002AE()
{
  Loader_Main();
}


// Function: sub_200002D4 @ 0x200002D4
int __fastcall sub_200002D4(int result, __int16 a2)
{
  *(_WORD *)(result + 4) = a2 & 0x1FF;
  return result;
}


// Function: sub_200002DC @ 0x200002DC
int __fastcall sub_200002DC(int a1)
{
  return *(_WORD *)(a1 + 4) & 0x1FF;
}


// Function: sub_200002E4 @ 0x200002E4
BOOL __fastcall sub_200002E4(_WORD *a1, __int16 a2)
{
  return (unsigned __int16)(*a1 & a2) != 0;
}


// Function: sub_200002F4 @ 0x200002F4
int *sub_200002F4()
{
  int *result; // r0
  int v1; // r1
  int v2; // r2

  result = off_200003C8;
  v1 = dword_200003CC;
  *off_200003C8 = dword_200003CC;
  v2 = dword_200003D0;
  *result = dword_200003D0;
  result[16] = v1;
  result[16] = v2;
  return result;
}


// Function: sub_20000304 @ 0x20000304
int *sub_20000304()
{
  int *result; // r0

  result = off_200003D4;
  *off_200003D4 |= 0x80u;
  result[16] |= 0x80u;
  return result;
}


// Function: sub_20000318 @ 0x20000318
int __fastcall sub_20000318(_WORD *a1, __int16 a2)
{
  int result; // r0
  int *v5; // r4
  int *v6; // r4

  result = sub_200003E4(0x2000);
  if ( a1 >= (_WORD *)off_200003D8 )
  {
    if ( result == 4 )
    {
      v6 = off_200003D4;
      off_200003D4[16] |= 1u;
      *a1 = a2;
      result = sub_20000420(0x2000);
      v6[16] &= 0x1FFEu;
    }
  }
  else if ( result == 4 )
  {
    v5 = off_200003D4;
    *off_200003D4 |= 1u;
    *a1 = a2;
    result = sub_20000400(0x2000);
    *v5 &= 0x1FFEu;
  }
  return result;
}


// Function: sub_20000374 @ 0x20000374
int __fastcall sub_20000374(int result)
{
  if ( result >= 0 )
    *off_200003DC[0] = result;
  else
    off_200003DC[0][16] = result;
  return result;
}


// Function: sub_20000382 @ 0x20000382
int sub_20000382()
{
  int result; // r0

  result = 4;
  if ( (*off_200003DC[0] & 1) != 0 )
    return 1;
  if ( (*off_200003DC[0] & 4) != 0 )
    return 2;
  if ( (*off_200003DC[0] & 0x10) != 0 )
    return 3;
  return result;
}


// Function: sub_200003A4 @ 0x200003A4
int sub_200003A4()
{
  int result; // r0

  result = 4;
  if ( (*off_200003E0 & 1) != 0 )
    return 1;
  if ( (*off_200003E0 & 4) != 0 )
    return 2;
  if ( (*off_200003E0 & 0x10) != 0 )
    return 3;
  return result;
}


// Function: sub_200003E4 @ 0x200003E4
int __fastcall sub_200003E4(int a1)
{
  int result; // r0

  result = sub_20000382();
  while ( result == 1 )
  {
    if ( !a1 )
      return 5;
    result = sub_20000382();
    --a1;
  }
  if ( a1 )
    return result;
  return 5;
}


// Function: sub_20000400 @ 0x20000400
int __fastcall sub_20000400(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_20000382();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_20000382();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}


// Function: sub_20000420 @ 0x20000420
int __fastcall sub_20000420(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_200003A4();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_200003A4();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}

