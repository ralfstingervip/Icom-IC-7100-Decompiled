// Function: sub_8031DD8 @ 0x08031DD8
int sub_8031DD8()
{
  bool v0; // zf
  int result; // r0
  bool v2; // zf
  char *v3; // r0
  bool v4; // zf
  int v5; // [sp+0h] [bp-30h] BYREF

  v0 = byte_20001B61 == byte_200017A9;
  if ( byte_20001B61 == byte_200017A9 )
    v0 = byte_20001FB0 == 0;
  if ( !v0 )
  {
    __disable_irq();
    byte_20001FB0 = 0;
    sub_8030688(dword_200013FC, (int *)&byte_200017B4, 0x3B8u);
    __enable_irq();
  }
  sub_80409A8(10, &v5);
  result = v5;
  v2 = v5 == 16;
  if ( v5 != 16 )
    v2 = v5 == 4;
  if ( v2 )
  {
    if ( byte_200017BA == byte_2000104A )
    {
      v4 = byte_200017A9 == byte_200013F1;
      if ( byte_200017A9 == byte_200013F1 )
        v4 = byte_20001FB1 == 0;
      if ( v4 )
      {
        result = (unsigned __int8)byte_20001FB3;
        if ( byte_20001FB3 )
        {
          byte_20001FB4 = 1;
          sub_8031584();
          result = 0;
          byte_20001FB3 = 0;
        }
        return result;
      }
      sub_8030688(&dword_20001044, dword_200013FC, 0x3B8u);
      byte_20001FB1 = 0;
      v3 = &byte_20001FB4;
    }
    else
    {
      byte_2000104A = byte_200017BA;
      v3 = &byte_20001FB7;
    }
    *v3 = 1;
    return sub_8031584();
  }
  return result;
}

