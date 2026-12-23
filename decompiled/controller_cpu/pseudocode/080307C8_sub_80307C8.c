// Function: sub_80307C8 @ 0x080307C8
int __fastcall sub_80307C8(int a1)
{
  int v1; // r4
  int v2; // r0
  int v3; // r0
  int v4; // r0
  int v5; // r0
  int v6; // r0
  int v7; // r0
  int v8; // r0
  int v9; // r0
  int v10; // r0
  int v11; // r0
  int result; // r0

  v1 = 0;
  dword_40011010 = 2048;
  dword_40011014 = 2048;
  if ( a1 )
    dword_40011014 = 0x2000;
  else
    dword_40011010 = 0x2000;
  dword_40011010 = 2048;
  dword_40011014 = 2048;
  while ( (dword_40011008 & 0x200) == 0 )
    ;
  dword_40011010 = 2048;
  dword_40011014 = 2048;
  while ( (dword_40011008 & 0x200) != 0 )
    ;
  if ( (dword_40011008 & 0x1000) != 0 )
    v1 = 1;
  dword_40011010 = 2048;
  v2 = 2 * v1;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v2 |= 1u;
  dword_40011010 = 2048;
  v3 = 2 * v2;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v3 |= 1u;
  dword_40011010 = 2048;
  v4 = 2 * v3;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v4 |= 1u;
  dword_40011010 = 2048;
  v5 = 2 * v4;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v5 |= 1u;
  dword_40011010 = 2048;
  v6 = 2 * v5;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v6 |= 1u;
  dword_40011010 = 2048;
  v7 = 2 * v6;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v7 |= 1u;
  dword_40011010 = 2048;
  v8 = 2 * v7;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v8 |= 1u;
  dword_40011010 = 2048;
  v9 = 2 * v8;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v9 |= 1u;
  dword_40011010 = 2048;
  v10 = 2 * v9;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v10 |= 1u;
  dword_40011010 = 2048;
  v11 = 2 * v10;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v11 |= 1u;
  dword_40011010 = 2048;
  result = 2 * v11;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    result |= 1u;
  dword_40011014 = 2048;
  dword_40011010 = 256;
  return result;
}

