// Function: sub_8032A94 @ 0x08032A94
int __fastcall sub_8032A94(int a1, int a2, int a3, int a4)
{
  int v4; // r7
  int v5; // r7
  unsigned __int8 v6; // r6
  char v7; // r8
  char *v8; // r0
  int v10; // r0
  unsigned __int8 *v11; // r1
  unsigned __int8 *v12; // r0
  int v13; // r2
  int v14; // t1
  int v15; // t1

  v4 = (unsigned __int8)(byte_20001F26
                       + sub_8040B28(
                           (char *)&byte_20001E24 + (unsigned __int8)byte_20001F26,
                           (char *)dword_20001E44 + (unsigned __int8)byte_20001F26,
                           32 - (unsigned __int8)byte_20001F26));
  if ( (unsigned int)v4 < 0x21
    || (v4 = (unsigned __int8)sub_8040B28(&byte_20001E24, dword_20001E44, (unsigned __int8)byte_20001F26),
        (unsigned __int8)byte_20001F26 >= v4) )
  {
    v5 = byte_8032D88[v4];
    v6 = byte_8032DA8[v5];
    v7 = 0;
    if ( !v6 )
    {
      v8 = &byte_8032DA8[v5];
      do
        ++v6;
      while ( !*++v8 );
      v10 = v6 + v5;
      v11 = (unsigned __int8 *)&byte_20001E24 + v10 - 1;
      v12 = (unsigned __int8 *)dword_20001E44 + v10 - 1;
      while ( 1 )
      {
        v14 = *v11--;
        v13 = v14;
        v15 = *v12--;
        if ( v13 != v15 )
          break;
        if ( !v6 )
          goto LABEL_12;
        --v6;
        ++v7;
      }
    }
    if ( v6 )
    {
      __disable_irq();
      sub_8030688((_DWORD *)((char *)dword_20001E44 + v5), (int *)((char *)&byte_20001E24 + v5), v6);
      __enable_irq();
      sub_8032B38(v5, (char *)dword_20001E44 + v5, v6);
    }
LABEL_12:
    byte_20001F26 = v6 + v5 + v7;
  }
  return a4;
}

