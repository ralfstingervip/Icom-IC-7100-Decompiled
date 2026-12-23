; ============================================================================
; Function: sub_11804748
; Address:  0x11804748 - 0x11804824 (size=220 bytes, chunks=1)
; Callers (12):
;   <- 0x1180495C (sub_11804824) [Code_Near_Call]
;   <- 0x118049C8 (sub_11804824) [Code_Near_Call]
;   <- 0x11804AE0 (sub_11804824) [Code_Near_Call]
;   <- 0x11804B40 (sub_11804824) [Code_Near_Call]
;   <- 0x11804D48 (sub_11804824) [Code_Near_Call]
;   <- 0x11804D6C (sub_11804824) [Code_Near_Call]
;   <- 0x11804ECC (sub_11804824) [Code_Near_Call]
;   <- 0x11804F00 (sub_11804824) [Code_Near_Call]
;   <- 0x11804F12 (sub_11804824) [Code_Near_Call]
;   <- 0x11805524 (sub_1180540C) [Code_Near_Call]
;   <- 0x11805570 (sub_11805544) [Code_Near_Call]
;   <- 0x11810F00 (isr_INT7) [Code_Near_Call]
; Callees (1):
;   -> 0x11803F30 (sub_11803F30) [Code_Near_Call]
; ============================================================================

sub_11804748:
  ; XREF IN: 0x1180495C(Code_Near_Call), 0x118049C8(Code_Near_Call), 0x11804AE0(Code_Near_Call), 0x11804B40(Code_Near_Call), 0x11804D48(Code_Near_Call), 0x11804D6C(Code_Near_Call), 0x11804ECC(Code_Near_Call), 0x11804F00(Code_Near_Call), ... (+4)
  11804748  F731                      STW     .D2    B3, *B15--(8)
  1180474A  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180474C  D80F1005                  MV      .L1    A4, A10
  11804750  76822802                  STW     .D1    B4, *A10(10h)
  11804754  5ACA1000                  CMPEQ   .L2    6, B4, B0
  11804758  20A16C30            [!B0] BNOP    .S1    loc_11804818, 5  ; XREF OUT: 0x11804818:loc_11804818
  1180475C  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11804760  2482A901                  LDB     .D1    *A10(0Ch), A3
  11804764  6E6C                      NOP            4
  11804766  A621                      CMPEQ   .L1    1, A3, A0
  11804768  20A158D0            [!A0] BNOP    .S1    loc_11804810, 5  ; XREF OUT: 0x11804810:loc_11804810
  1180476C  6402A901                  LDW     .D1    *A10(20h), A3
  11804770  00600000                  NOP            4
  11804774  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11804778  64C22802                  LDW     .D1    *A10(18h), A4
  1180477C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11804780  2800B001                  MVK     .S1    6000h, A3
  11804784  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  11804788  C665                      MV      .L1    A3, A11
  1180478A  6E0C                      NOP
  1180478C  74E22C02                  STW     .D1    A4, *A11(1Ch)
  11804790  66022C02                  LDW     .D1    *A11, B4
  11804794  1682AB02                  LDBU    .D1    *A10(1Ch), B5
  11804798  6E4C                      NOP            3
  1180479A  43C2                      CLR     .S2    B4, 6, 6, B4
  1180479C  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  118047A0  0AF99702                  EXTU    .S2    B5, 31, 25, B5
  118047A4  FAAF1002                  OR      .L2    B5, B4, B4
  118047A8  76022C02                  STW     .D1    B4, *A11
  118047AC  10F2FE0F                  B       .S1    sub_11803F30  ; XREF OUT: 0x11803F30:sub_11803F30
  118047B0  62818501                  ADDKPC  .S2    loc_118047B4, B3, 4  ; XREF OUT: 0x118047B4:loc_118047B4
loc_118047B4:
  ; XREF IN: 0x118047B0(Code_Near_Jump)
  118047B4  66022C02                  LDW     .D1    *A11, B4
  118047B8  16A2AB02                  LDBU    .D1    *A10(1Dh), B5
  118047BC  00400000                  NOP            3
  118047C0  CAE71002                  CLR     .S2    B4, 7, 7, B4
  118047C4  0AF89702                  EXTU    .S2    B5, 31, 24, B5
  118047C8  FAAF1002                  OR      .L2    B5, B4, B4
  118047CC  76022C02                  STW     .D1    B4, *A11
  118047D0  58A38001                  MVK     .L1    0, A3
  118047D4  3482A901                  STB     .D1    A3, *A10(0Ch)
  118047D8  AA4C3002                  MVK     .S2    6099h, B4
  118047DC  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816099:unk_11816099
  118047E0  4D12                      LDBU    .D2    *B4, B4
  118047E2  6E6C                      NOP            4
  118047E4  5A4F1000                  AND     .L2    2, B4, B0
  118047E8  14C22B22            [B0]  LDBU    .D1    *A10(1Eh), A4
  118047EC  6402AD21            [B0]  LDW     .D1    *A11(20h), A3
  118047F0  2A100022            [B0]  MVK     .S2    20h, B4
  118047F4  7A902C22            [B0]  ADD     .L2X   B4, A11, B4
  118047F8  00000000                  NOP
  118047FC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11804800  A00C1122            [B0]  SHL     .S1    A4, 8, A4
  11804804  C80F8D21            [B0]  CLR     .S1    A3, 8, 15, A3
  11804808  F88F8C21            [B0]  OR      .L1    A4, A3, A3
  1180480C  F4029021            [B0]  STW     .D2    A3, *B4
loc_11804810:
  ; XREF IN: 0x11804768(Code_Near_Jump)
  11804810  58A39C01                  MVK     .L1    7, A3
  11804814  7482A801                  STW     .D1    A3, *A10(10h)
loc_11804818:
  ; XREF IN: 0x11804758(Code_Near_Jump)
  11804818  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180481A  F771                      LDW     .D2    *++B15(8), B3
  1180481C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11804820  6E6C                      NOP            4
  11804822  EFA1                      BNOP    .S2    B3, 5
