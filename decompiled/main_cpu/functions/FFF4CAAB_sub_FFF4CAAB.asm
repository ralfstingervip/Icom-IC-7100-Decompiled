; ============================================================================
; Function: sub_FFF4CAAB
; Address:  0xFFF4CAAB - 0xFFF4CAF6 (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EFF7 (sub_FFF3EFF7) [Code_Near_Jump]
; ============================================================================

sub_FFF4CAAB:
  ; XREF IN: 0xFFF3EFF7(Code_Near_Jump)
  FFF4CAAB  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4CAB1  FB225CD00000      mov.l   #byte_D05C, r2  ; XREF OUT: 0x0000D05C:byte_D05C
  FFF4CAB7  712407            add     #7, r2, r4
  FFF4CABA  B115              movu.b  4[r1], r5
  FFF4CABC  E014              mov.l   [r1], [r4]
  FFF4CABE  B11C              movu.b  5[r1], r4
  FFF4CAC0  6845              shlr    #4, r5
  FFF4CAC2  C325              mov.b   r5, [r2]
  FFF4CAC4  FDDB45            shll    #1Bh, r4, r5
  FFF4CAC7  69E5              shlr    #1Eh, r5
  FFF4CAC9  802D              mov.b   r5, 1[r2]
  FFF4CACB  FDDD45            shll    #1Dh, r4, r5
  FFF4CACE  FB3297C70000      mov.l   #byte_C797, r3  ; XREF OUT: 0x0000C797:byte_C797
  FFF4CAD4  69E5              shlr    #1Eh, r5
  FFF4CAD6  5A34D408          movu.b  8D4h[r3], r4
  FFF4CADA  6435              and     #3, r5
  FFF4CADC  75243F            and     #3Fh, r4 ; '?'
  FFF4CADF  6C65              shll    #6, r5
  FFF4CAE1  5754              or      r5, r4
  FFF4CAE3  CB34D408          mov.b   r4, 8D4h[r3]
  FFF4CAE7  71140A            add     #0Ah, r1, r4
  FFF4CAEA  EC45              mov.l   [r4], r5
  FFF4CAEC  71240B            add     #0Bh, r2, r4
  FFF4CAEF  E345              mov.l   r5, [r4]
  FFF4CAF1  C5120E02          mov.b   0Eh[r1], 2[r2]
  FFF4CAF5  02                rts
