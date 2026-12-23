// Function: sub_80335EA @ 0x080335EA
__int64 sub_80335EA()
{
  int v0; // r6
  __int64 v1; // r2
  int v2; // r1
  unsigned int v3; // r2
  __int64 v5; // [sp+0h] [bp-20h] BYREF

  v5 = qword_2001344C;
  HIDWORD(qword_2001344C) += 2;
  if ( HIDWORD(qword_2001344C) < HIDWORD(v5) )
    LODWORD(qword_2001344C) = qword_2001344C + 1;
  if ( (qword_2001344C & 1) != 0 )
    v0 = 8;
  else
    v0 = 0;
  while ( byte_20013464[0] )
  {
    v2 = (int)*(&off_8066F70 + (unsigned __int8)byte_20013464[0]);
    v3 = *(_DWORD *)v2;
    if ( (*(_BYTE *)(v2 + 6) & 8) == v0 )
    {
      HIDWORD(v1) = HIDWORD(qword_2001344C);
      if ( HIDWORD(qword_2001344C) < v3 )
        return v5;
    }
    else
    {
      HIDWORD(v1) = HIDWORD(v5);
      if ( HIDWORD(v5) >= v3 )
        return v5;
    }
    LODWORD(v1) = &v5;
    sub_8033536((unsigned __int8)byte_20013464[0], v2, v1);
  }
  return v5;
}

