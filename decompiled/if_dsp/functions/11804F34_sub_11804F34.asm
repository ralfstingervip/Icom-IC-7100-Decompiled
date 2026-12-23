; ============================================================================
; Function: sub_11804F34
; Address:  0x11804F34 - 0x11804F70 (size=60 bytes, chunks=1)
; Callees (1):
;   -> 0x11804824 (sub_11804824) [Code_Near_Call]
; ============================================================================

sub_11804F34:
  ; XREF IN: 0x11805534(Data_Offset)
  11804F34  F654BC01                  STW     .D2    B3, *B15--(8)
  11804F38  F4223C05                  STW     .D2    A10, *B15(4)
  11804F3C  000080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11804F40  58A38001                  MVK     .L1    0, A3
  11804F44  68409F01                  MVKH    .S1    3E800000h, A3
  11804F48  006E1005                  MPYSP   .M1    A3, A4, A10
  11804F4C  2AA03602                  MVK     .S2    6D40h, B4
  11804F50  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816D40:unk_11816D40
  11804F54  6E2C                      NOP            2
  11804F56  4692                      MV      .L1X   B4, A4
  11804F58  5B8E              ||      CALLP   .S2    sub_11804824, B3  ; XREF OUT: 0x11804824:sub_11804824
  11804F5A  0795              ||      MV      .L2X   A10, B4
  11804F5C  009800EC          .fphead n, l, W, BU, br, nosat, 1100000b
  11804F60  D80F2802                  MV      .L1    A10, A4
  11804F64  E4223C05                  LDW     .D2    *B15(4), A10
  11804F68  F771                      LDW     .D2    *++B15(8), B3
  11804F6A  6E6C                      NOP            4
  11804F6C  62A38C00                  BNOP    .S2    B3, 5
