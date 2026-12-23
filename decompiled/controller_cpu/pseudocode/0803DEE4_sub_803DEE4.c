// Function: sub_803DEE4 @ 0x0803DEE4
void sub_803DEE4()
{
  int v0; // r4
  char v1; // r5
  _DWORD *v2; // r6
  char v3; // r0
  unsigned __int8 v4; // [sp+8h] [bp-48h] BYREF
  char v5; // [sp+9h] [bp-47h]
  unsigned __int8 v6; // [sp+Ah] [bp-46h]
  char v7; // [sp+Bh] [bp-45h]
  __int16 v8; // [sp+Ch] [bp-44h] BYREF
  unsigned __int8 v9[4]; // [sp+10h] [bp-40h] BYREF
  char *v10; // [sp+14h] [bp-3Ch]
  char v11; // [sp+18h] [bp-38h]
  char v12; // [sp+19h] [bp-37h]
  char v13; // [sp+1Ah] [bp-36h]
  char v14; // [sp+1Ch] [bp-34h] BYREF
  int v15; // [sp+1Dh] [bp-33h] BYREF

  v8 = 0;
  v9[0] = 3;
  v13 = 0;
  v12 = 0;
  v0 = 0;
  v1 = 7;
  v2 = &dword_20001044;
  do
  {
    v4 = 10;
    v6 = -110;
    v7 = 29;
    v5 = v1;
    sub_803E2BE(&v4, (unsigned __int8)v0);
    v4 = 19;
    v5 += 8;
    v6 = -124;
    v7 = 0;
    sub_802FD28((int)v2 + 595, 24);
    v11 = v3;
    if ( *((_BYTE *)v2 + 643) )
    {
      v14 = 42;
      sub_8030688(&v15, (_DWORD *)((char *)v2 + 595), 0x18u);
      v10 = &v14;
      ++v11;
    }
    else
    {
      v10 = (char *)v2 + 595;
    }
    sub_803E4F4(12, (unsigned __int8)v0, v9, v6, (char *)&v8 + 1, &v8);
    sub_803A65E(&v4, v9, 0, HIBYTE(v8), v8);
    ++v0;
    v2 = (_DWORD *)((char *)v2 + 50);
    v1 += 28;
  }
  while ( v0 < 4 );
}

