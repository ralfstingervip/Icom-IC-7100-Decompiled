; ============================================================================
; Function: sub_11800AEC
; Address:  0x11800AEC - 0x11800C0C (size=288 bytes, chunks=1)
; Callers (2):
;   <- 0x11800C60 (sub_11800C0C) [Code_Near_Call]
;   <- 0x1180DA08 (sub_1180D994) [Code_Near_Call]
; Callees (2):
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11800AEC:
  ; XREF IN: 0x11800C60(Code_Near_Call), 0x1180DA08(Code_Near_Call)
  11800AEC  7735                      STW     .D2    B10, *B15--(8)
  11800AEE  F731                      STW     .D2    B3, *B15--(8)
  11800AF0  7785                      STDW    .D2    A11:A10, *B15--(8)
  11800AF2  F78C                      SUBAW   .D2    B15, 4, B15
  11800AF4  4646                      MV      .L1    A4, A10
  11800AF6  4E76              ||      MV      .S1X   B4, A11
  11800AF8  2E800300                  LDB     .D2    *B14(380h), B0  ; XREF OUT: 0x1182D888:byte_1182D888
  11800AFC  000480E7          .fphead n, l, W, BU, nobr, nosat, 0111100b
  11800B00  2A304505                  MVK     .S2    0FFFF8A60h, B10
  11800B04  EAC00805                  MVKH    .S2    11810000h, B10  ; XREF OUT: 0x11818A60:unk_11818A60
  11800B08  00200000                  NOP            2
  11800B0C  21A10B30            [!B0] BNOP    .S1    loc_11800B2C, 5  ; XREF OUT: 0x11800B2C:loc_11800B2C
  11800B10  E402A831          ||[!B0] LDW     .D2    *B10, A3
  11800B14  10902A00                  B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  11800B18  62618801                  ADDKPC  .S2    loc_11800B20, B3, 3  ; XREF OUT: 0x11800B20:loc_11800B20
  11800B1C  28100002                  MVK     .S1    20h, A4
loc_11800B20:
  ; XREF IN: 0x11800B18(Code_Near_Jump)
  11800B20  4662                      MV      .L1    A4, A3
  11800B22  0785              ||      MV      .L2    B10, B4
  11800B24  3500                      STW     .D2    A3, *B4
  11800B26  2706                      MVK     .L2    0, B4
  11800B28  3E800302                  STB     .D2    B4, *B14(380h)  ; XREF OUT: 0x1182D888:byte_1182D888
loc_11800B2C:
  ; XREF IN: 0x11800B0C(Code_Near_Jump)
  11800B2C  64022C02                  LDW     .D1    *A11, A4
  11800B30  D84B1100                  CMPLTU  .L1    0Ah, A4, A0
  11800B34  58A314C2            [A0]  MVK     .L1    5, A4
  11800B38  66222C02                  LDW     .D1    *A11(4), B4
  11800B3C  010070E0          .fphead p, l, W, BU, nobr, nosat, 0000011b
  11800B40  DA4B1100                  CMPLTU  .L2    0Ah, B4, B0
  11800B44  5AA31422            [B0]  MVK     .L2    5, B4
  11800B48  2B6C9402                  MVK     .S2    28D8h, B5
  11800B4C  283C9402          ||      MVK     .S1    2878h, A5
  11800B50  6BC18802                  MVKH    .S2    11820000h, B5  ; XREF OUT: 0x118228D8:flt_118228D8
  11800B54  68C18802          ||      MVKH    .S1    11820000h, A5  ; XREF OUT: 0x11822878:flt_11822878
  11800B58  419C9403                  ADDAW   .D1    A5, A4, A7
  11800B5C  429C9404          ||      ADDAW   .D2    B5, B4, B9
  11800B60  E702A402                  LDW     .D2    *B9, B5
  11800B64  DC01              ||      LDW     .D1    *A7, A5
  11800B66  6E6C                      NOP            4
  11800B68  00BE9402                  MPYSP   .M1X   A5, B5, A5
  11800B6C  5A80A802                  ADD     .L2    4, B10, B5
  11800B70  6E2C                      NOP            2
  11800B72  D500                      STW     .D2    A5, *B5
  11800B74  2B010004                  MVK     .S2    2, B8
  11800B78  5A809402          ||      ADD     .L2    4, B5, B5
  11800B7C  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11800B80  D6021404                  STH     .D2    B8, *B5
  11800B84  A18C1004                  SHL     .S1    A4, 4, A8
  11800B88  2AC00B08          ||      MVK     .S2    1780h, B16
  11800B8C  6AC10808                  MVKH    .S2    11820000h, B16  ; XREF OUT: 0x11821780:flt_11821780
  11800B90  7A10A202                  ADD     .L2X   B16, A8, B5
  11800B94  ED10                      LDDW    .D2    *B5, B7:B6
  11800B96  07C8                      MV      .L2    B16, B6
  11800B98  76038C03          ||      STNDW   .D1    B7:B6, *A3
  11800B9C  000814E4          .fphead p, l, DW/NDW, W, nobr, nosat, 0100000b
  11800BA0  29700C03                  MVK     .S1    18E0h, A6
  11800BA4  A28C1002          ||      SHL     .S2    B4, 4, B4
  11800BA8  68C10803                  MVKH    .S1    11820000h, A6  ; XREF OUT: 0x118218E0:flt_118218E0
  11800BAC  40D2                      ADD     .L1X   A6, B4, A4
  11800BAE  4C00                      LDDW    .D1    *A4, A5:A4
  11800BB0  47B3                      MV      .L2X   A6, B5
  11800BB2  6E4C                      NOP            3
  11800BB4  74438C02                  STNDW   .D1    A5:A4, *A3(10h)
  11800BB8  78101902                  ADD     .L1X   A8, B6, A4
  11800BBC  000004E3          .fphead n, l, DW/NDW, W, nobr, nosat, 0011000b
  11800BC0  64231002                  LDDW    .D1    *A4(8), A5:A4
  11800BC4  74238C02                  STNDW   .D1    A5:A4, *A3(8)
  11800BC8  41A2                      ADD     .L2    B5, B4, B4
  11800BCA  4D30                      LDDW    .D2    *B4(8), B5:B4
  11800BCC  76638C02                  STNDW   .D1    B5:B4, *A3(18h)
  11800BD0  35AC                      STW     .D2    A7, *-B15(4)
  11800BD2  BC03                      LDW     .D1    *A7, A3
  11800BD4  E6022402          ||      LDW     .D2    *B9, B4
  11800BD8  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11800BDC  000294E2          .fphead p, l, DW/NDW, W, nobr, nosat, 0010100b
  11800BE0  6E4C                      NOP            3
  11800BE2  45DC                      STW     .D2    A8, *-B15(8)
  11800BE4  D6C23C04                  STH     .D2    B8, *B15(0Ch)
  11800BE8  101FFF0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11800BEC  5A803C02                  ADD     .L2    4, B15, B4
  11800BF0  D80F2802                  MV      .L1    A10, A4
  11800BF4  62418601                  ADDKPC  .S2    loc_11800BF8, B3, 2  ; XREF OUT: 0x11800BF8:loc_11800BF8
loc_11800BF8:
  ; XREF IN: 0x11800BF4(Code_Near_Jump)
  11800BF8  52088007                  ADDK    .S2    16, B15
  11800BFC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11800C00  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11800C02  F771                      LDW     .D2    *++B15(8), B3
  11800C04  6E4C                      NOP            3
  11800C06  7775                      LDW     .D2    *++B15(8), B10
  11800C08  62A38C00                  BNOP    .S2    B3, 5
