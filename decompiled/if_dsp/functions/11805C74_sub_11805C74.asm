; ============================================================================
; Function: sub_11805C74
; Address:  0x11805C74 - 0x11805CA0 (size=44 bytes, chunks=1)
; ============================================================================

sub_11805C74:
  ; XREF IN: 0x118169C4(Data_Offset), 0x1182B774(Data_Offset)
  11805C74  2820B002                  MVK     .S1    6040h, A5
  11805C78  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816040:unk_11816040
  11805C7C  008040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  11805C80  64029401                  LDW     .D1    *A5, A3
  11805C84  2A6C3602                  MVK     .S2    6CD8h, B4
  11805C88  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CD8:unk_11816CD8
  11805C8C  6E2C                      NOP            2
  11805C8E  3500                      STW     .D2    A3, *B4
  11805C90  D80F9401                  MV      .L1    A5, A3
  11805C94  74020C02                  STW     .D1    A4, *A3
  11805C98  62A38C00                  BNOP    .S2    B3, 5
  11805C9C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
