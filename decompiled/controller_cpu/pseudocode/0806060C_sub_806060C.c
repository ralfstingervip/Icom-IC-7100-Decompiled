// Function: sub_806060C @ 0x0806060C
int __fastcall sub_806060C(int result, int a2, int a3, _BYTE *a4)
{
  *a4 = 23;
  if ( !byte_2000106D )
  {
    result = sub_8060D34(result, a2, &unk_8060EDC, 2);
    if ( result != 255 )
      a4[1] = result;
  }
  return result;
}

