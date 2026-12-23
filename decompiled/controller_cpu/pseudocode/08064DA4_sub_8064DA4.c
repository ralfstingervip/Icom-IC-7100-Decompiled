// Function: sub_8064DA4 @ 0x08064DA4
int __fastcall sub_8064DA4(int a1, unsigned int a2)
{
  int result; // r0
  unsigned __int8 *v3; // r11
  int v4; // r0
  unsigned __int8 v5[8]; // [sp+0h] [bp-38h] BYREF
  unsigned __int8 v6[48]; // [sp+8h] [bp-30h] BYREF

  for ( result = (unsigned __int8)byte_20001FBA;
        (unsigned __int8)byte_20001FBA < 0x1Cu;
        result = (unsigned __int8)byte_20001FBA )
  {
    if ( (unsigned __int8)byte_20001FBA >= 0x11u )
    {
      if ( (unsigned __int8)byte_20001FBA >= 0x12u )
      {
        if ( (unsigned __int8)byte_20001FBA >= 0x14u )
        {
          if ( (unsigned __int8)byte_20001FBA >= 0x18u )
          {
            if ( (unsigned __int8)byte_20001FBA < 0x1Cu )
              sub_8065252();
          }
          else
          {
            v3 = (unsigned __int8 *)dword_806543C[((unsigned __int8)byte_20001FBA - 20) / 2];
            do
            {
              while ( 1 )
              {
                sub_8065312();
                a2 = *v3;
                if ( ((unsigned __int8)byte_20001FBA - 20) % 2 )
                  break;
                if ( a2 >= 0xFD )
                  goto LABEL_25;
              }
            }
            while ( a2 >= 3 );
          }
        }
        else
        {
          sub_8065290();
        }
      }
      else
      {
        HIBYTE(word_20001F12) = 0;
        do
        {
          sub_8065312();
          if ( (byte_20001E35 & 4) == 0 )
            HIBYTE(word_20001F12) = 0;
        }
        while ( HIBYTE(word_20001F12) < 2u );
      }
    }
    else
    {
      sub_8030648(v5, 5u);
      v5[byte_8065420[(unsigned __int8)byte_20001FBA] & 0xF] = 1 << (byte_8065420[(unsigned __int8)byte_20001FBA] >> 4);
      HIBYTE(word_20001F12) = 0;
      do
      {
        sub_8065312();
        sub_8030688(v6, (int *)&byte_20001E32, 5u);
        v6[3] &= 0xF2u;
        if ( sub_80310E4(v6, v5, 5u) )
          HIBYTE(word_20001F12) = 0;
      }
      while ( HIBYTE(word_20001F12) < 2u );
    }
LABEL_25:
    v4 = (unsigned __int8)byte_20001FBA++ + 1;
    sub_806533C(v4, a2);
  }
  return result;
}

