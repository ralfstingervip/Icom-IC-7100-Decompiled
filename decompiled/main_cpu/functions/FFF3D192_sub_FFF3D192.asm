; ============================================================================
; Function: sub_FFF3D192
; Address:  0xFFF3D192 - 0xFFF3D1FB (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D152 (sub_FFF3D0F0) [Code_Near_Call]
; ============================================================================

sub_FFF3D192:
  ; XREF IN: 0xFFF3D152(Code_Near_Call)
  FFF3D192  FB12B2360000      mov.l   #byte_36B2, r1  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D198  591531            movu.b  31h[r1], r5
  FFF3D19B  6105              cmp     #0, r5
  FFF3D19D  11                beq.s   loc_FFF3D1A6  ; XREF OUT: 0xFFF3D1A6:loc_FFF3D1A6
  FFF3D19E  591226            movu.b  26h[r1], r2
  FFF3D1A1  591F27            movu.b  27h[r1], r15
  FFF3D1A4  2E21              bra.b   loc_FFF3D1C5  ; XREF OUT: 0xFFF3D1C5:loc_FFF3D1C5
loc_FFF3D1A6:
  ; XREF IN: 0xFFF3D19D(Code_Near_Jump)
  FFF3D1A6  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3D1AC  5855              movu.b  [r5], r5
  FFF3D1AE  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3D1B4  751524            mul     #24h, r5 ; '$'
  FFF3D1B7  4B54              add     r5, r4
  FFF3D1B9  B142              movu.b  4[r4], r2
  FFF3D1BB  F54705            btst    #7, 5[r4].b
  FFF3D1BE  FCDB52            scgeu.l r5
  FFF3D1C1  64F2              and     #0Fh, r2
  FFF3D1C3  EF5F              mov.l   r5, r15
loc_FFF3D1C5:
  ; XREF IN: 0xFFF3D1A4(Code_Near_Jump)
  FFF3D1C5  FB5264CAF9FF      mov.l   #unk_FFF9CA64, r5  ; XREF OUT: 0xFFF9CA64:unk_FFF9CA64
  FFF3D1CB  FEC254            movu.b  [r2, r5], r4
  FFF3D1CE  71131E            add     #1Eh, r1, r3
  FFF3D1D1  FD2034            mov.b   r4, [r3+]
  FFF3D1D4  6102              cmp     #0, r2
  FFF3D1D6  200C              beq.b   loc_FFF3D1E2  ; XREF OUT: 0xFFF3D1E2:loc_FFF3D1E2
  FFF3D1D8  6112              cmp     #1, r2
  FFF3D1DA  10                beq.s   loc_FFF3D1E2  ; XREF OUT: 0xFFF3D1E2:loc_FFF3D1E2
  FFF3D1DB  6162              cmp     #6, r2
  FFF3D1DD  15                beq.s   loc_FFF3D1E2  ; XREF OUT: 0xFFF3D1E2:loc_FFF3D1E2
  FFF3D1DE  6172              cmp     #7, r2
  FFF3D1E0  210C              bne.b   loc_FFF3D1EC  ; XREF OUT: 0xFFF3D1EC:loc_FFF3D1EC
loc_FFF3D1E2:
  ; XREF IN: 0xFFF3D1D6(Code_Near_Jump), 0xFFF3D1DA(Code_Near_Jump), 0xFFF3D1DD(Code_Near_Jump)
  FFF3D1E2  5BFF              movu.b  r15, r15
  FFF3D1E4  610F              cmp     #0, r15
  FFF3D1E6  2011              beq.b   loc_FFF3D1F7  ; XREF OUT: 0xFFF3D1F7:loc_FFF3D1F7
  FFF3D1E8  F83409            mov.b   #9, [r3]
  FFF3D1EB  0A                bra.s   loc_FFF3D1F5  ; XREF OUT: 0xFFF3D1F5:loc_FFF3D1F5
loc_FFF3D1EC:
  ; XREF IN: 0xFFF3D1E0(Code_Near_Jump)
  FFF3D1EC  6132              cmp     #3, r2
  FFF3D1EE  14                beq.s   loc_FFF3D1F2  ; XREF OUT: 0xFFF3D1F2:loc_FFF3D1F2
  FFF3D1EF  6152              cmp     #5, r2
  FFF3D1F1  1E                bne.s   loc_FFF3D1F7  ; XREF OUT: 0xFFF3D1F7:loc_FFF3D1F7
loc_FFF3D1F2:
  ; XREF IN: 0xFFF3D1EE(Code_Near_Jump)
  FFF3D1F2  F8340B            mov.b   #0Bh, [r3]
loc_FFF3D1F5:
  ; XREF IN: 0xFFF3D1EB(Code_Near_Jump)
  FFF3D1F5  6213              add     #1, r3
loc_FFF3D1F7:
  ; XREF IN: 0xFFF3D1E6(Code_Near_Jump), 0xFFF3D1F1(Code_Near_Jump)
  FFF3D1F7  F834FF            mov.b   #-1, [r3]
  FFF3D1FA  02                rts
