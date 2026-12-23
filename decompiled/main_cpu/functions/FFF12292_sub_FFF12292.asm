; ============================================================================
; Function: sub_FFF12292
; Address:  0xFFF12292 - 0xFFF122CA (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF122FF (sub_FFF122E3) [Code_Near_Call]
;   <- 0xFFF123D2 (sub_FFF123AE) [Code_Near_Call]
; ============================================================================

sub_FFF12292:
  ; XREF IN: 0xFFF122FF(Code_Near_Call), 0xFFF123D2(Code_Near_Call)
  FFF12292  FB32362C0000      mov.l   #byte_2C36, r3  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12298  B0BD              movu.b  3[r3], r5
  FFF1229A  6135              cmp     #3, r5
  FFF1229C  1E                bne.s   loc_FFF122A2  ; XREF OUT: 0xFFF122A2:loc_FFF122A2
  FFF1229D  593165            movu.b  65h[r3], r1
  FFF122A0  2E25              bra.b   loc_FFF122C5  ; XREF OUT: 0xFFF122C5:loc_FFF122C5
loc_FFF122A2:
  ; XREF IN: 0xFFF1229C(Code_Near_Jump)
  FFF122A2  6165              cmp     #6, r5
  FFF122A4  210C              bne.b   loc_FFF122B0  ; XREF OUT: 0xFFF122B0:loc_FFF122B0
  FFF122A6  59313A            movu.b  3Ah[r3], r1
  FFF122A9  59344F            movu.b  4Fh[r3], r4
  FFF122AC  4B41              add     r4, r1
  FFF122AE  2E17              bra.b   loc_FFF122C5  ; XREF OUT: 0xFFF122C5:loc_FFF122C5
loc_FFF122B0:
  ; XREF IN: 0xFFF122A4(Code_Near_Jump)
  FFF122B0  6145              cmp     #4, r5
  FFF122B2  14                beq.s   loc_FFF122B6  ; XREF OUT: 0xFFF122B6:loc_FFF122B6
  FFF122B3  6155              cmp     #5, r5
  FFF122B5  18                bne.s   loc_FFF122BD  ; XREF OUT: 0xFFF122BD:loc_FFF122BD
loc_FFF122B6:
  ; XREF IN: 0xFFF122B2(Code_Near_Jump)
  FFF122B6  593473            movu.b  73h[r3], r4
  FFF122B9  593588            movu.b  88h[r3], r5
  FFF122BC  0E                bra.s   loc_FFF122C2  ; XREF OUT: 0xFFF122C2:loc_FFF122C2
loc_FFF122BD:
  ; XREF IN: 0xFFF122B5(Code_Near_Jump)
  FFF122BD  B5B4              movu.b  16h[r3], r4
  FFF122BF  59352B            movu.b  2Bh[r3], r5
loc_FFF122C2:
  ; XREF IN: 0xFFF122BC(Code_Near_Jump)
  FFF122C2  FF2145            add     r4, r5, r1
loc_FFF122C5:
  ; XREF IN: 0xFFF122A0(Code_Near_Jump), 0xFFF122AE(Code_Near_Jump)
  FFF122C5  6211              add     #1, r1
  FFF122C7  5B11              movu.b  r1, r1
  FFF122C9  02                rts
