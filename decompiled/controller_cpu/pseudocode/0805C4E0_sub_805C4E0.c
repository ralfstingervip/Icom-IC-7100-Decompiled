// Function: sub_805C4E0 @ 0x0805C4E0
unsigned __int8 *sub_805C4E0()
{
  int v0; // r5
  unsigned int v1; // r3
  int v2; // r0
  bool v3; // zf
  unsigned int v4; // r5
  __int16 v5; // r6
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf
  bool v9; // zf
  unsigned __int8 *result; // r0
  char v11; // r3
  unsigned int v12; // r1
  unsigned __int8 v13[28]; // [sp+4h] [bp-1Ch] BYREF

  v0 = sub_802EFF2(0, 0x88u, (unsigned __int8)byte_20001293);
  v13[0] = 6;
  v13[1] = 3;
  v13[2] = -66;
  v13[3] = 122;
  sub_803AC5C(v13, 2u, 1, v1);
  sub_803C038();
  sub_80403BE((unsigned __int8)byte_20001295, (unsigned __int8)byte_20001294);
  v2 = byte_8062CA5[16 * v0];
  v3 = v2 == 0;
  if ( byte_8062CA5[16 * v0] )
    v3 = v2 == 1;
  if ( v3 || v2 == 2 )
  {
    v4 = 11;
    v5 = 144;
  }
  else
  {
    v4 = 16;
    v5 = 139;
  }
  v6 = byte_2000135F == 101;
  if ( byte_2000135F != 101 )
    v6 = byte_2000135E == 1;
  if ( v6 )
    sub_802FBE8(v4, 8u, v5, 27, 1);
  v7 = byte_2000135F == 102;
  if ( byte_2000135F != 102 )
    v7 = byte_2000135E == 2;
  if ( v7 )
    sub_802FBE8(v4, 0x24u, v5, 27, 1);
  v8 = byte_2000135F == 103;
  if ( byte_2000135F != 103 )
    v8 = byte_2000135E == 3;
  if ( v8 )
    sub_802FBE8(v4, 0x40u, v5, 27, 1);
  v9 = byte_2000135F == 104;
  if ( byte_2000135F != 104 )
    v9 = byte_2000135E == 4;
  if ( v9 )
    sub_802FBE8(v4, 0x5Cu, v5, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_2000135F;
  switch ( byte_2000135F )
  {
    case 'i':
      sub_802FBE8(0xA4u, 9u, 25, 35, 1);
      v11 = 39;
      v12 = 7;
      break;
    case 'j':
      sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
      v11 = 39;
      v12 = 51;
      break;
    case 'k':
      sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
      v11 = 23;
      v12 = 97;
      break;
    default:
      return result;
  }
  return sub_802F002(0xA2u, v12, 29, v11);
}

