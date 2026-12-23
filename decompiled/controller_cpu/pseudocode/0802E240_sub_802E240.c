// Function: sub_802E240 @ 0x0802E240
unsigned int __fastcall sub_802E240(unsigned int result)
{
  bool v1; // zf
  bool v2; // zf
  bool v3; // zf
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf

  if ( result >= 0xA )
  {
    if ( (unsigned __int8)(result - 48) >= 0xAu )
    {
      switch ( result )
      {
        case '.':
          return 10;
        case '+':
          return 11;
        case '-':
          return 12;
        default:
          v1 = result == 65;
          if ( result != 65 )
            v1 = result == 97;
          if ( v1 )
          {
            return 13;
          }
          else
          {
            v2 = result == 66;
            if ( result != 66 )
              v2 = result == 98;
            if ( v2 )
            {
              return 14;
            }
            else
            {
              v3 = result == 67;
              if ( result != 67 )
                v3 = result == 99;
              if ( v3 )
              {
                return 15;
              }
              else
              {
                v4 = result == 68;
                if ( result != 68 )
                  v4 = result == 100;
                if ( v4 )
                {
                  return 16;
                }
                else
                {
                  v5 = result == 69;
                  if ( result != 69 )
                    v5 = result == 101;
                  if ( v5 )
                  {
                    return 17;
                  }
                  else
                  {
                    v6 = result == 77;
                    if ( result != 77 )
                      v6 = result == 109;
                    if ( v6 )
                    {
                      return 18;
                    }
                    else
                    {
                      v7 = result == 75;
                      if ( result != 75 )
                        v7 = result == 107;
                      if ( v7 )
                        return 19;
                      else
                        return 255;
                    }
                  }
                }
              }
            }
          }
      }
    }
    else
    {
      return (unsigned __int8)(result - 48);
    }
  }
  return result;
}

