// Function: sub_8001A4E @ 0x08001A4E
int __fastcall sub_8001A4E(unsigned __int16 *a1, __int16 a2)
{
  int v3; // r1
  int v4; // r3
  int v5; // r3
  int v6; // r3
  int v7; // r0
  bool v8; // zf

  v3 = 0;
  v4 = (unsigned __int8)a2 >> 5;
  if ( v4 == 1 )
  {
    v5 = a1[6];
  }
  else if ( v4 == 2 )
  {
    v5 = a1[8];
  }
  else
  {
    v5 = a1[10];
  }
  v6 = v5 & (1 << (a2 & 0x1F));
  v7 = *a1 & (1 << SHIBYTE(a2));
  v8 = v6 == 0;
  if ( v6 )
    v8 = v7 == 0;
  if ( !v8 )
    return 1;
  return v3;
}

