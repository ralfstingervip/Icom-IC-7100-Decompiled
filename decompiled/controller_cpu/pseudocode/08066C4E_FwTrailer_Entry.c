// Function: FwTrailer_Entry @ 0x08066C4E
int FwTrailer_Entry()
{
  SCB_VTOR = (int)&App_VectorTable;
  return sub_8033114();
}

