; ============================================================================
; Function: sub_11814934
; Address:  0x11814934 - 0x11814A60 (size=300 bytes, chunks=1)
; Callers (1):
;   <- 0x11814924 (sub_11814880) [Code_Near_Jump]
; Callees (1):
;   -> 0x118148EC (sub_11814880) [Code_Near_Jump]
; ============================================================================

sub_11814934:
  11814934  C91E1004                  CLR     .S1    A4, 0, 30, A8
  11814938  231F9002          ||      ABSSP   .S2X   A4, B5
  1181493C  00000000          ||      NOP
  11814940  2933B304                  MVK     .S1    6666h, A9
  11814944  2A4C8004          ||      MVK     .S2    98h, B9
  11814948  09389001                  EXTU    .S1    A4, 1, 24, A3
  1181494C  2A390004          ||      MVK     .S2    72h, B8
  11814950  FB180D01                  CMPGT   .L2X   B8, A3, B2
  11814954  F9782401          ||      CMPGT   .L1X   A3, B9, A2
  11814958  69C39F04          ||      MVKH    .S1    3F860000h, A9
  1181495C  00000000          ||      NOP
  11814960  F95F8800                  OR      .L1X   A2, B2, A1
  11814964  62BE2400          ||      CMPGTSP .S2X   B5, A9, B0
  11814968  63030C80            [A1]  B       .S2    B3
  1181496C  FA000080          ||[A1]  ZERO    .L2    B0
  11814970  91F1FF2F            [B0]  B       .S1    loc_118148EC  ; XREF OUT: 0x118148EC:loc_118148EC
  11814974  AAED0702          ||      MVK     .S2    0FDBh, B4
  11814978  EBE41F02                  MVKH    .S2    3FC90000h, B4
  1181497C  FA000003          ||      ZERO    .L2    B6
  11814980  F81F11A2            [A2]  OR      .L1X   A8, B4, A4
loc_11814984:
  ; XREF IN: 0x11814924(Code_Near_Jump)
  11814984  008E1090            [!A1] MPYSP   .M1    A4, A4, A0
  11814988  AADABD02                  MVK     .S2    7BB5h, B5
  1181498C  A811D502                  MVK     .S1    0FFFFAA23h, A5
  11814990  6855DF02                  MVKH    .S1    0BEAA0000h, A5
  11814994  000E8001                  MPYSP   .M1    A0, A0, A3
  11814998  2A12EB03                  MVK     .S2    0FFFFD624h, B7
  1181499C  6A32DE02                  MVKH    .S2    0BC640000h, B5
  118149A0  6B8B9D03                  MVKH    .S2    3B160000h, B7
  118149A4  02BE8000          ||      MPYSP   .M2X   B5, A0, B1
  118149A8  02FE0C01                  MPYSP   .M2X   B7, A3, B2
  118149AC  AA7ABD04                  MVK     .S2    7AF5h, B9
  118149B0  AB60D802                  MVK     .S2    0FFFFB0C1h, B5
  118149B4  000E8C00          ||      MPYSP   .M1    A0, A3, A1
  118149B8  6B269F02                  MVKH    .S2    3E4C0000h, B5
  118149BC  006E8C03          ||      MPYSP   .M1    A3, A3, A7
  118149C0  AB8E9303                  MVK     .S2    271Dh, B7
  118149C4  1A428400          ||      ADDSP   .L2    B2, B1, B1
  118149C8  EB08DF03                  MVKH    .S2    0BE110000h, B7
  118149CC  007E1401          ||      MPYSP   .M1X   A3, B5, A2
  118149D0  29AEA102                  MVK     .S1    435Ch, A5
  118149D4  03FE8403          ||      MPYSP   .M2X   B7, A1, B7
  118149D8  01AE0000          ||      MPYSP   .M1    A5, A0, A0
  118149DC  EAEB9E04          ||      MVKH    .S2    3DD70000h, B9
  118149E0  012E8C00                  MPYSP   .M1    A1, A3, A1
  118149E4  033E9D02          ||      MPYSP   .M2X   B9, A7, B5
  118149E8  E8909E02          ||      MVKH    .S1    3D210000h, A5
  118149EC  19B28402                  ADDSP   .L1X   A5, B1, A5
  118149F0  00EE8C03          ||      MPYSP   .M1    A7, A3, A7
  118149F4  A8DF9701                  MVK     .S1    2FBFh, A3
  118149F8  69CADE01                  MVKH    .S1    0BD940000h, A3
  118149FC  00000000          ||      NOP
  11814A00  016E0400                  MPYSP   .M1    A3, A1, A0
  11814A04  19428001          ||      ADDSP   .L1    A2, A0, A3
  11814A08  1AA29C02          ||      ADDSP   .L2    B5, B7, B5
  11814A0C  00AE9C02                  MPYSP   .M1    A5, A7, A5
  11814A10  00000000                  NOP
  11814A14  E2069800                  OR      .S2    B0, B6, B1
  11814A18  18729401                  ADDSP   .L1X   A3, B5, A3
  11814A1C  18A20000                  ADDSP   .L1    A5, A0, A0
  11814A20  A001A000                  MV      .S1    A8, A1
  11814A24  00200000                  NOP            2
  11814A28  18620000                  ADDSP   .L1    A3, A0, A0
  11814A2C  00400000                  NOP            3
  11814A30  000E9001                  MPYSP   .M1    A0, A4, A3
  11814A34  A0111000                  MV      .S1X   B4, A0
  11814A38  A8ED0730            [!B0] MVK     .S1    0FDBh, A0
  11814A3C  E8242030            [!B0] MVKH    .S1    40490000h, A0
  11814A40  18629001                  ADDSP   .L1    A3, A4, A3
  11814A44  C0080050            [!B1] ZERO    .D1    A0
  11814A48  88FF0380            [A1]  SET     .S1    A0, 31, 31, A0
  11814A4C  62030C00                  B       .S2    B3
  11814A50  38020C22            [B0]  SUBSP   .L1    A0, A3, A4
  11814A54  18020C32            [!B0] ADDSP   .L1    A0, A3, A4
  11814A58  00400000                  NOP            3
  11814A5C  00000000                  NOP
