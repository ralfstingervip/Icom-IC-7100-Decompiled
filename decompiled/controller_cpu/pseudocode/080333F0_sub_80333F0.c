// Function: sub_80333F0 @ 0x080333F0
int sub_80333F0()
{
  int v0; // r4
  int v1; // r5
  int result; // r0

  v0 = sub_8040E86();
  v1 = sub_8040E72();
  sub_8040E8C(dword_2001345C);
  result = v1 | v0;
  LOBYTE(word_20013444) = v1 | v0;
  return result;
}

