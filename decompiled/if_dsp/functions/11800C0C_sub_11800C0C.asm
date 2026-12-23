; ============================================================================
; Function: sub_11800C0C
; Address:  0x11800C0C - 0x11800CB8 (size=172 bytes, chunks=1)
; Callers (1):
;   <- 0x1180A824 (sub_11809720) [Code_Near_Call]
; Callees (2):
;   -> 0x11800AEC (sub_11800AEC) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_11800C0C:
  ; XREF IN: 0x1180A824(Code_Near_Call)
  11800C0C  7735                      STW     .D2    B10, *B15--(8)
  11800C0E  F731                      STW     .D2    B3, *B15--(8)
  11800C10  7725                      STW     .D2    A10, *B15--(8)
  11800C12  4746                      MV      .L2    B4, B10
  11800C14  D80F1005          ||      MV      .L1    A4, A10
  11800C18  2912B001                  MVK     .S1    6024h, A3
  11800C1C  000260E3          .fphead n, l, W, BU, nobr, nosat, 0011011b
  11800C20  2A4E4502          ||      MVK     .S2    0FFFF8A9Ch, B4
  11800C24  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816024:unk_11816024
  11800C28  64028C02                  LDW     .D1    *A3, A5
  11800C2C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818A9C:unk_11818A9C
  11800C30  5D10                      LDW     .D2    *B4, B5
  11800C32  6E2C                      NOP            2
  11800C34  081C1602                  EXTU    .S1    A5, 16, 28, A4
  11800C38  089C9601                  EXTU    .S1    A5, 20, 28, A3
  11800C3C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11800C40  A3819002                  ADD     .S2    4, B4, B5
  11800C44  7ABA1000          ||      CMPEQ   .L2X   B5, A4, B0
  11800C48  E6029422            [B0]  LDW     .D2    *B5, B5
  11800C4C  66C8                [!B0] MVK     .L1    0, A0
  11800C4E  6E4C                      NOP            3
  11800C50  787A1420            [B0]  CMPEQ   .L1X   A3, B5, A0
  11800C54  20A116C0            [A0]  BNOP    .S1    loc_11800C6C, 5  ; XREF OUT: 0x11800C6C:loc_11800C6C
  11800C58  4500                      STW     .D2    A4, *B4
  11800C5A  3520                      STW     .D2    A3, *B4(4)
  11800C5C  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11800C60  90D1FF0F                  B       .S1    sub_11800AEC  ; XREF OUT: 0x11800AEC:sub_11800AEC
  11800C64  62618301                  ADDKPC  .S2    loc_11800C6C, B3, 3  ; XREF OUT: 0x11800C6C:loc_11800C6C
  11800C68  D80F2802                  MV      .L1    A10, A4
loc_11800C6C:
  ; XREF IN: 0x11800C54(Code_Near_Jump), 0x11800C64(Code_Near_Jump)
  11800C6C  6422A901                  LDW     .D1    *A10(24h), A3
  11800C70  58A38002                  MVK     .L1    0, A5
  11800C74  6864A102                  MVKH    .S1    42C80000h, A5
  11800C78  6E2C                      NOP            2
  11800C7A  B005                      ADD     .L1    8, A3, A3
  11800C7C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11800C80  64020C02                  LDW     .D1    *A3, A4
  11800C84  608E1400                  CMPGTSP .S1    A4, A5, A0
  11800C88  58A300C2            [A0]  MVK     .L1    0, A4
  11800C8C  74020CC2            [A0]  STW     .D1    A4, *A3
  11800C90  6422A9C1            [A0]  LDW     .D1    *A10(24h), A3
  11800C94  74620CC2            [A0]  STW     .D1    A4, *A3(0Ch)
  11800C98  9075FF0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11800C9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11800CA0  D80F2802                  MV      .L1    A10, A4
  11800CA4  62418301                  ADDKPC  .S2    loc_11800CAC, B3, 2  ; XREF OUT: 0x11800CAC:loc_11800CAC
  11800CA8  DA0F2802                  MV      .L2    B10, B4
loc_11800CAC:
  ; XREF IN: 0x11800CA4(Code_Near_Jump)
  11800CAC  7765                      LDW     .D2    *++B15(8), A10
  11800CAE  F771                      LDW     .D2    *++B15(8), B3
  11800CB0  6E4C                      NOP            3
  11800CB2  7775                      LDW     .D2    *++B15(8), B10
  11800CB4  62A38C00                  BNOP    .S2    B3, 5
