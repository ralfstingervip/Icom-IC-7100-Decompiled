// Function: sub_806533C @ 0x0806533C
int sub_806533C()
{
  unsigned int v0; // r4
  int v1; // r5
  int v2; // r6
  unsigned int v3; // r0
  __int64 v4; // r0
  int v5; // r2
  int v6; // r3
  int v7; // r3
  int v9; // [sp+0h] [bp-18h]
  int v10; // [sp+4h] [bp-14h]

  v0 = 128;
  v1 = 128;
  v2 = 0;
  LOBYTE(v9) = 0;
  byte_20001FB4 = 1;
  sub_8031584();
  if ( (unsigned int)(unsigned __int8)byte_20001FBA - 28 >= 4 )
  {
    if ( (unsigned __int8)byte_20001FBA < 0x2Du )
    {
      switch ( ((unsigned __int8)byte_20001FBA - 32) % 10 )
      {
        case 4:
          v0 = 0;
          break;
        case 5:
          v0 = 255;
          break;
        case 6:
          v1 = 0;
          break;
        case 7:
          v1 = 255;
          break;
        case 8:
          LOBYTE(v9) = -16;
          break;
        case 9:
          LOBYTE(v9) = -16;
          v2 = 255;
          break;
        default:
          break;
      }
    }
  }
  else
  {
    v2 = 255;
    v3 = ((unsigned __int8)byte_20001FBA - 28) % 4;
    if ( v3 )
    {
      if ( v3 == 2 )
      {
        LOBYTE(v9) = 32;
      }
      else if ( v3 >= 2 )
      {
        if ( v3 == 3 )
          LOBYTE(v9) = 16;
      }
      else
      {
        LOBYTE(v9) = 0x80;
      }
    }
    else
    {
      LOBYTE(v9) = 64;
    }
  }
  v4 = sub_80314EE(v0);
  sub_8031154(v1, SHIDWORD(v4), v5, v6);
  sub_8001A9C(v9);
  return sub_803116A(v2, v9, v10, v7);
}

