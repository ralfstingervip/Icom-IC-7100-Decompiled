; ============================================================================
; Function: sub_11814DF0
; Address:  0x11814DF0 - 0x11814E20 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0x11814E48 (sub_11814E20) [Code_Near_Jump]
; ============================================================================

sub_11814DF0:
  11814DF0  110D0000                  B       .S1    loc_11814E48  ; XREF OUT: 0x11814E48:loc_11814E48
  11814DF4  2A3C4D00          ||      MVK     .S2    0FFFF9A78h, B0
  11814DF8  29001004                  MVK     .S1    2000h, A8
  11814DFC  6A2A2100          ||      MVKH    .S2    42540000h, B0
  11814E00  694D1E04                  MVKH    .S1    3C9A0000h, A8
  11814E04  019E8001          ||      MPYSP   .M1X   A4, B0, A3
  11814E08  2AC7AE04          ||      MVK     .S2    5D8Eh, B9
  11814E0C  297EC203                  MVK     .S1    0FFFF84FCh, A7
  11814E10  FB040002          ||      SUB     .L2    B0, B0, B5:B4
  11814E14  EA09A004          ||      MVKH    .S2    40130000h, B9
  11814E18  684D9A03                  MVKH    .S1    349A0000h, A7
  11814E1C  42091304                  ADD     .D2    B4, 18h, B8
