// Function: sub_8033670 @ 0x08033670
int *__fastcall sub_8033670(int *result)
{
  int v1; // r1

  *result &= 0xFFFEu;
  *result = 0;
  result[1] = 0;
  result[2] = 0;
  result[3] = 0;
  if ( result == (int *)&unk_40020008 )
  {
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF;
  }
  else if ( result == (int *)&unk_4002001C )
  {
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF0;
  }
  else if ( result == (int *)&unk_40020030 )
  {
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF00;
  }
  else
  {
    if ( result != (int *)&unk_40020044 )
    {
      if ( result == (int *)&unk_40020058 )
      {
        result = &dword_40020004;
      }
      else
      {
        if ( result == (int *)&unk_4002006C )
        {
          result = &dword_40020004;
          v1 = dword_40020004 | 0xF00000;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020080 )
        {
          result = &dword_40020004;
          v1 = dword_40020004 | 0xF000000;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020408 )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_4002041C )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF0;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020430 )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF00;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020444 )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF000;
          goto LABEL_26;
        }
        if ( result != (int *)&unk_40020458 )
          return result;
        result = &dword_40020404;
      }
      v1 = *result | 0xF0000;
      goto LABEL_26;
    }
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF000;
  }
LABEL_26:
  *result = v1;
  return result;
}

