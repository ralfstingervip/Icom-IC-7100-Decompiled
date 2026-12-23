; ============================================================================
; Function: sub_118141F0
; Address:  0x118141F0 - 0x118143B8 (size=456 bytes, chunks=1)
; Callers (2):
;   <- 0x11811FC0 (dsp_init) [Code_Near_Call]
;   <- 0x11814184 (sub_118140C4) [Code_Near_Jump]
; ============================================================================

sub_118141F0:
  ; XREF IN: 0x11811FC0(Code_Near_Call)
  118141F0  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  118141F4  2706                      MVK     .L2    0, B4
  118141F6  6E4C                      NOP            3
  118141F8  76220D02                  STW     .D1    B4, *A3(24h)
  118141FC  0080A0E5          .fphead n, l, W, BU, br, nosat, 0101101b
  11814200  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814204  53B2                      MVK     .S2    85, B4
  11814206  6E4C                      NOP            3
  11814208  76020C02                  STW     .D1    B4, *A3
  1181420C  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814210  2606                      MVK     .L1    0, A4
  11814212  6E4C                      NOP            3
  11814214  74220C02                  STW     .D1    A4, *A3(4)
  11814218  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  1181421C  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11814220  28000202                  MVK     .S1    400h, A4
  11814224  00400000                  NOP            3
  11814228  74420C02                  STW     .D1    A4, *A3(8)
  1181422C  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814230  2606                      MVK     .L1    0, A4
  11814232  6E4C                      NOP            3
  11814234  74620C02                  STW     .D1    A4, *A3(0Ch)
  11814238  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  1181423C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11814240  DA1F1002                  MV      .L2X   A4, B4
  11814244  00400000                  NOP            3
  11814248  76820C02                  STW     .D1    B4, *A3(10h)
  1181424C  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814250  76A20C02                  STW     .D1    B4, *A3(14h)
  11814254  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814258  74C20C02                  STW     .D1    A4, *A3(18h)
  1181425C  000018E0          .fphead p, h, W, BU, nobr, nosat, 0000000b
  11814260  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814264  A8FF0102                  MVK     .S1    3FFh, A4
  11814268  00400000                  NOP            3
  1181426C  74E20C02                  STW     .D1    A4, *A3(1Ch)
  11814270  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814274  4692                      MV      .L1X   B4, A4
  11814276  6E4C                      NOP            3
loc_11814278:
  11814278  74020D02                  STW     .D1    A4, *A3(20h)
  1181427C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11814280  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814284  00600000                  NOP            4
  11814288  76420D02                  STW     .D1    B4, *A3(28h)
  1181428C  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  11814290  2726                      MVK     .L2    1, B4
  11814292  6E4C                      NOP            3
  11814294  76620D02                  STW     .D1    B4, *A3(2Ch)
  11814298  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  1181429C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  118142A0  00600000                  NOP            4
  118142A4  74820D02                  STW     .D1    A4, *A3(30h)
  118142A8  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  118142AC  4692                      MV      .L1X   B4, A4
  118142AE  6E4C                      NOP            3
  118142B0  74E20D02                  STW     .D1    A4, *A3(3Ch)
  118142B4  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  118142B8  2706                      MVK     .L2    0, B4
  118142BA  6E4C                      NOP            3
  118142BC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118142C0  76420E02                  STW     .D1    B4, *A3(48h)
  118142C4  6C548101                  LDW     .D2    *B14(550h), A3  ; XREF OUT: 0x1182DA58:pI2C0_REGS
  118142C8  28103102                  MVK     .S1    6220h, A4
  118142CC  00400000                  NOP            3
  118142D0  74220D02                  STW     .D1    A4, *A3(24h)
  118142D4  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  118142D8  4692                      MV      .L1X   B4, A4
  118142DA  6E4C                      NOP            3
  118142DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118142E0  74220D02                  STW     .D1    A4, *A3(24h)
  118142E4  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  118142E8  53B2                      MVK     .S2    85, B4
  118142EA  6E4C                      NOP            3
  118142EC  76020C02                  STW     .D1    B4, *A3
  118142F0  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  118142F4  00600000                  NOP            4
  118142F8  74220C02                  STW     .D1    A4, *A3(4)
  118142FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11814300  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814304  28000202                  MVK     .S1    400h, A4
  11814308  00400000                  NOP            3
  1181430C  74420C02                  STW     .D1    A4, *A3(8)
  11814310  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814314  2706                      MVK     .L2    0, B4
  11814316  6E4C                      NOP            3
  11814318  76620C02                  STW     .D1    B4, *A3(0Ch)
  1181431C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11814320  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814324  4692                      MV      .L1X   B4, A4
  11814326  6E4C                      NOP            3
  11814328  74820C02                  STW     .D1    A4, *A3(10h)
  1181432C  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814330  00600000                  NOP            4
  11814334  74A20C02                  STW     .D1    A4, *A3(14h)
  11814338  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  1181433C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11814340  00600000                  NOP            4
  11814344  74C20C02                  STW     .D1    A4, *A3(18h)
  11814348  6E550102                  LDW     .D2    *B14(554h), B4  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  1181434C  AAFF8102                  MVK     .S2    3FFh, B5
  11814350  6E4C                      NOP            3
  11814352  55F0                      STW     .D2    B5, *B4(1Ch)
  11814354  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814358  4792                      MV      .L2X   A4, B4
  1181435A  6E4C                      NOP            3
  1181435C  000000EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  11814360  76020D02                  STW     .D1    B4, *A3(20h)
  11814364  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814368  00600000                  NOP            4
  1181436C  74420D02                  STW     .D1    A4, *A3(28h)
  11814370  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814374  2726                      MVK     .L2    1, B4
  11814376  6E4C                      NOP            3
  11814378  76620D02                  STW     .D1    B4, *A3(2Ch)
  1181437C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11814380  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814384  26E6                      MVK     .L1    7, A4
  11814386  6E4C                      NOP            3
  11814388  74820D02                  STW     .D1    A4, *A3(30h)
  1181438C  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11814390  2646                      MVK     .L1    2, A4
  11814392  6E4C                      NOP            3
  11814394  74E20D02                  STW     .D1    A4, *A3(3Ch)
  11814398  6C558101                  LDW     .D2    *B14(554h), A3  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  1181439C  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  118143A0  2606                      MVK     .L1    0, A4
  118143A2  6E4C                      NOP            3
  118143A4  74420E02                  STW     .D1    A4, *A3(48h)
  118143A8  6E550102                  LDW     .D2    *B14(554h), B4  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  118143AC  2A10B102                  MVK     .S2    6220h, B5
  118143B0  6E4C                      NOP            3
  118143B2  5538                      STW     .D2    B5, *B4(24h)
  118143B4  62A38C00                  BNOP    .S2    B3, 5
