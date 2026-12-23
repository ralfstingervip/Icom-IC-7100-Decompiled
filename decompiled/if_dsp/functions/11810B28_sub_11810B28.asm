; ============================================================================
; Function: sub_11810B28
; Address:  0x11810B28 - 0x11810C4C (size=292 bytes, chunks=1)
; Callees (2):
;   -> 0x11815F40 (sub_11815F40) [Code_Near_Call]
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Call]
; ============================================================================

sub_11810B28:
  11810B28  7735                      STW     .D2    B10, *B15--(8)
  11810B2A  F731                      STW     .D2    B3, *B15--(8)
  11810B2C  7725                      STW     .D2    A10, *B15--(8)
  11810B2E  4746                      MV      .L2    B4, B10
  11810B30  D80F1005          ||      MV      .L1    A4, A10
  11810B34  44C2A801                  LDH     .D1    *A10(0Ch), A3
  11810B38  FA580D00                  CMPGT   .L2X   B10, A3, B0
  11810B3C  800090E1          .fphead p, l, W, BU, nobr, nosat, 0001100b
  11810B40  20A12830            [!B0] BNOP    .S1    loc_11810B90, 5  ; XREF OUT: 0x11810B90:loc_11810B90
  11810B44  57C22805                  STH     .D1    B10, *A10(0Ch)
  11810B48  D81FA801          ||      MV      .L1X   B10, A3
  11810B4C  44022800                  LDH     .D1    *A10, A0
  11810B50  6E6C                      NOP            4
  11810B52  3AA6                [!A0] BNOP    .S1    loc_11810B70, 5  ; XREF OUT: 0x11810B70:loc_11810B70
  11810B54  10800A00                  B       .S1    sub_11815F40  ; XREF OUT: 0x11815F40:sub_11815F40
  11810B58  64422802                  LDW     .D1    *A10(8), A4
  11810B5C  008000E2          .fphead n, l, W, BU, br, nosat, 0010000b
  11810B60  62618101                  ADDKPC  .S2    loc_11810B64, B3, 3  ; XREF OUT: 0x11810B64:loc_11810B64
loc_11810B64:
  ; XREF IN: 0x11810B60(Code_Near_Jump)
  11810B64  137C0A10                  CALLP   .S2    sub_11815F40, B3  ; XREF OUT: 0x11815F40:sub_11815F40
  11810B68  64222902          ||      LDW     .D1    *A10(24h), A4
  11810B6C  44C2A801                  LDH     .D1    *A10(0Ch), A3
loc_11810B70:
  ; XREF IN: 0x11810B52(Code_Near_Jump)
  11810B70  10840A00                  B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  11810B74  62618701                  ADDKPC  .S2    loc_11810B7C, B3, 3  ; XREF OUT: 0x11810B7C:loc_11810B7C
  11810B78  A08C0C02                  SHL     .S1    A3, 4, A4
loc_11810B7C:
  ; XREF IN: 0x11810B74(Code_Near_Jump)
  11810B7C  74422802                  STW     .D1    A4, *A10(8)
  11810B80  44C2A801                  LDH     .D1    *A10(0Ch), A3
  11810B84  6E6C                      NOP            4
  11810B86  CA65                      SHL     .S1    A3, 3, A4
  11810B88  12800A10          ||      CALLP   .S2    sub_11815F80, B3  ; XREF OUT: 0x11815F80:sub_11815F80
  11810B8C  74222902                  STW     .D1    A4, *A10(24h)
loc_11810B90:
  ; XREF IN: 0x11810B40(Code_Near_Jump)
  11810B90  DB0F2802                  MV      .L2    B10, B4
  11810B94  56022805          ||      STH     .D1    B10, *A10
  11810B98  58A38001                  MVK     .L1    0, A3
  11810B9C  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11810BA0  7422A801                  STW     .D1    A3, *A10(4)
  11810BA4  DA0A2800                  CMPLT   .L2    0, B10, B0
  11810BA8  20A12330            [!B0] BNOP    .S1    loc_11810BE6, 5  ; XREF OUT: 0x11810BE6:loc_11810BE6
  11810BAC  DA1F8C02                  MV      .L2X   A3, B5
  11810BB0  7A402902                  ADD     .L2    B10, B10, B4
  11810BB4  41EE                      ADD     .L2    -1, B4, B4
  11810BB6  674E                      SPLOOPD        0Dh
  11810BB8  07F5              ||      MV      .L2X   A10, B7
  11810BBA  6FDA              ||      MVC     .S2    B4, ILC
  11810BBC  001800EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11810BC0  CD51                      LDW     .D2    *B7(8), B4
  11810BC2  6E4C                      NOP            3
  11810BC4  E62C                      SPMASK         2
  11810BC6  C7C2              ||      MV      .L2    B5, B6
  11810BC8  55D4                      STW     .D2    B5, *B4[B6]
  11810BCA  CD51                      LDW     .D2    *B7(8), B4
  11810BCC  00600000                  NOP            4
  11810BD0  42DC1002                  ADDAW   .D2    B4, B6, B4
  11810BD4  6147                      ADD     .L2    2, B6, B6
  11810BD6  5530              ||      STW     .D2    B5, *B4(4)
  11810BD8  E61C                      SPKERNEL        0,1
  11810BDA  C657                      MV      .L1X   B7, A10
  11810BDC  0404E0EC          .fphead n, l, W, BU, nobr, nosat, 1100111b
  11810BE0  46022802                  LDH     .D1    *A10, B4
  11810BE4  6E6C                      NOP            4
loc_11810BE6:
  ; XREF IN: 0x11810BA8(Code_Near_Jump)
  11810BE6  2712                      CMPLT   .L2    0, B4, B0
  11810BE8  20A12B30            [!B0] BNOP    .S1    loc_11810C36, 5  ; XREF OUT: 0x11810C36:loc_11810C36
  11810BEC  A706                      MVK     .L2    0, B5
  11810BEE  0665                      MV      .L1    A10, A3
  11810BF0  66220D02                  LDW     .D1    *A3(24h), B4
  11810BF4  DA0F1403                  MV      .L2    B5, B6
  11810BF8  00400010                  DINT
  11810BFC  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  11810C00  6E2C                      NOP            2
  11810C02  55D4                      STW     .D2    B5, *B4[B6]
  11810C04  44020C02                  LDH     .D1    *A3, A4
  11810C08  66220D02                  LDW     .D1    *A3(24h), B4
  11810C0C  6127                      ADD     .L2    1, B6, B6
  11810C0E  6E2C                      NOP            2
loc_11810C10:
  ; XREF IN: 0x11810C14(Code_Near_Jump)
  11810C10  4082                      ADD     .L1    A4, A4, A4
  11810C12  289F                      CMPGT   .L1X   A4, B6, A0
  11810C14  130200C0            [A0]  B       .S2    loc_11810C10  ; XREF OUT: 0x11810C10:loc_11810C10
  11810C18  F6CA90C2          ||[A0]  STW     .D2    B5, *B4[B6]
  11810C1C  000020E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  11810C20  44020C02                  LDH     .D1    *A3, A4
  11810C24  00000000                  NOP
  11810C28  66220D02                  LDW     .D1    *A3(24h), B4
  11810C2C  6E0C                      NOP
  11810C2E  6127                      ADD     .L2    1, B6, B6
  11810C30  01600010                  RINT
  11810C34  C645              ||      MV      .L1    A3, A10
loc_11810C36:
  ; XREF IN: 0x11810BE8(Code_Near_Jump)
  11810C36  A605                      MVK     .L1    0, A3
  11810C38  7402A901                  STW     .D1    A3, *A10(20h)
  11810C3C  000000E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11810C40  7765                      LDW     .D2    *++B15(8), A10
  11810C42  F771                      LDW     .D2    *++B15(8), B3
  11810C44  6E4C                      NOP            3
  11810C46  7775                      LDW     .D2    *++B15(8), B10
  11810C48  62A38C00                  BNOP    .S2    B3, 5
