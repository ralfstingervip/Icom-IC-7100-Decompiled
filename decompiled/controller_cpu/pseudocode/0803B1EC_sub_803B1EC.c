// Function: sub_803B1EC @ 0x0803B1EC
void __fastcall sub_803B1EC(int a1, int *a2)
{
  int *v2; // r5
  char v3; // r6
  bool v4; // zf
  char v5; // r0
  int v6; // r7
  int v7; // r8
  int *v8; // r9
  bool v9; // zf
  int v10; // [sp+0h] [bp-30h] BYREF
  int v11; // [sp+4h] [bp-2Ch] BYREF
  int v12; // [sp+8h] [bp-28h] BYREF

  v2 = a2;
  v3 = 0;
  v4 = a1 == 0;
  if ( a1 )
    v4 = a2 == 0;
  if ( !v4 )
  {
    a2 = (int *)a2[1];
    v4 = a2 == 0;
  }
  if ( !v4 && *((_BYTE *)v2 + 8) == 8 )
  {
    sub_8030688(&v10, a2, 3u);
    HIBYTE(v10) = 46;
    sub_8030688(&v11, (int *)(v2[1] + 3), 3u);
    HIBYTE(v11) = 46;
    sub_8030688(&v12, (int *)(v2[1] + 6), 3u);
    v5 = *((_BYTE *)v2 + 8);
    v6 = (unsigned __int8)(v5 + 2);
    v7 = 0;
    if ( v5 != -2 )
    {
      v8 = &v10;
      do
      {
        sub_802E3E8();
        v9 = v7 == 3;
        if ( v7 != 3 )
          v9 = v7 == 7;
        if ( v9 )
          ++v3;
        ++v7;
        v8 = (int *)((char *)v8 + 1);
      }
      while ( v7 < v6 );
    }
  }
}

