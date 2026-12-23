// Function: sub_8030650 @ 0x08030650
int __fastcall sub_8030650(unsigned __int8 *a1)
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
  return result;
}

