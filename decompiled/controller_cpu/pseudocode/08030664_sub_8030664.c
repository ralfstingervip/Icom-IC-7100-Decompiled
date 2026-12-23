// Function: sub_8030664 @ 0x08030664
int __fastcall sub_8030664(unsigned __int8 *a1)
{
  int v1; // r1
  int result; // r0
  bool v3; // cf

  v1 = *a1;
  result = 0;
  v3 = (unsigned int)(v1 - 129) >= 0x1F;
  if ( (unsigned int)(v1 - 129) >= 0x1F )
    v3 = (unsigned int)(v1 - 224) >= 0x10;
  if ( !v3 )
    return 1;
  if ( (unsigned int)(v1 - 161) < 0x3F )
    return 2;
  return result;
}

