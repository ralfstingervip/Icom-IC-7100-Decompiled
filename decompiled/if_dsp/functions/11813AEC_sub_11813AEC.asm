; ============================================================================
; Function: sub_11813AEC
; Address:  0x11813AEC - 0x11813BA8 (size=188 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FB8 (dsp_init) [Code_Near_Call]
; ============================================================================

sub_11813AEC:
  ; XREF IN: 0x11811FB8(Code_Near_Call)
  11813AEC  6C5A8101                  LDW     .D2    *B14(568h), A3  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813AF0  2606                      MVK     .L1    0, A4
  11813AF2  6E4C                      NOP            3
  11813AF4  74020C02                  STW     .D1    A4, *A3
  11813AF8  6C5A8101                  LDW     .D2    *B14(568h), A3  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813AFC  0180A0E2          .fphead n, l, W, BU, br, nosat, 0010101b
  11813B00  2626                      MVK     .L1    1, A4
  11813B02  6E4C                      NOP            3
  11813B04  74020C02                  STW     .D1    A4, *A3
  11813B08  6C5A8101                  LDW     .D2    *B14(568h), A3  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B0C  2666                      MVK     .L1    3, A4
  11813B0E  6E4C                      NOP            3
  11813B10  74220C02                  STW     .D1    A4, *A3(4)
  11813B14  6C5A8101                  LDW     .D2    *B14(568h), A3  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B18  A8010702                  MVK     .S1    0E03h, A4
  11813B1C  000020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11813B20  00400000                  NOP            3
  11813B24  74A20C02                  STW     .D1    A4, *A3(14h)
  11813B28  6C5A8101                  LDW     .D2    *B14(568h), A3  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B2C  2A040202                  MVK     .S2    408h, B4
  11813B30  EA000002                  MVKH    .S2    10000h, B4
  11813B34  00200000                  NOP            2
  11813B38  76820E02                  STW     .D1    B4, *A3(50h)
  11813B3C  5AA30002                  MVK     .L2    0, B4
  11813B40  6A010802                  MVKH    .S2    10020000h, B4
  11813B44  7E690102                  STW     .D2    B4, *B14(5A4h)  ; XREF OUT: 0x1182DAAC:dword_1182DAAC
  11813B48  6E5A8102                  LDW     .D2    *B14(568h), B5  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B4C  6E6C                      NOP            4
  11813B4E  C5F8                      STW     .D2    B4, *B5(3Ch)
  11813B50  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B54  58A38001                  MVK     .L1    0, A3
  11813B58  68048401                  MVKH    .S1    8080000h, A3
  11813B5C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11813B60  00200000                  NOP            2
  11813B64  F4429201                  STW     .D2    A3, *B4(48h)
  11813B68  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B6C  A665                      MVK     .L1    3, A3
  11813B6E  6E4C                      NOP            3
  11813B70  F4629201                  STW     .D2    A3, *B4(4Ch)
  11813B74  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B78  9312                      MVK     .S2    16, B5
  11813B7A  6E4C                      NOP            3
  11813B7C  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11813B80  F6429002                  STW     .D2    B5, *B4(8)
  11813B84  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B88  A706                      MVK     .L2    0, B5
  11813B8A  6E4C                      NOP            3
  11813B8C  F6629002                  STW     .D2    B5, *B4(0Ch)
  11813B90  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813B94  6E6C                      NOP            4
  11813B96  4186                      ADD     .L2    4, B4, B4
  11813B98  5D10                      LDW     .D2    *B4, B5
  11813B9A  6E6C                      NOP            4
  11813B9C  000080EC          .fphead n, l, W, BU, nobr, nosat, 1100100b
  11813BA0  A31A                      SET     .S2    B5, 24, 24, B5
  11813BA2  5510                      STW     .D2    B5, *B4
  11813BA4  62A38C00                  BNOP    .S2    B3, 5
