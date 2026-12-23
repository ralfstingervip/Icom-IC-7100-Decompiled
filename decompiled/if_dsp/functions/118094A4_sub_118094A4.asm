; ============================================================================
; Function: sub_118094A4
; Address:  0x118094A4 - 0x118094B4 (size=16 bytes, chunks=1)
; ============================================================================

sub_118094A4:
  ; XREF IN: 0x11806EA4(Data_Offset), 0x11806EF0(Data_Offset), 0x11806F38(Data_Offset), 0x11806F80(Data_Offset), 0x11806FC8(Data_Offset), 0x11807010(Data_Offset), 0x11807058(Data_Offset), 0x11807130(Data_Offset), ... (+4)
  118094A4  58A38001                  MVK     .L1    0, A3
  118094A8  68409F01                  MVKH    .S1    3E800000h, A3
  118094AC  006E1002                  MPYSP   .M1    A3, A4, A4
  118094B0  62A38C00                  BNOP    .S2    B3, 5
