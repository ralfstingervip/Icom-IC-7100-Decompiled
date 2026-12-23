; ============================================================================
; Function: sub_FFF14194
; Address:  0xFFF14194 - 0xFFF141CC (size=56 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF14CF5 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF2E9FA (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF32B16 (sub_FFF329EA) [Code_Near_Call]
; ============================================================================

sub_FFF14194:
  ; XREF IN: 0xFFF14CF5(Code_Near_Call), 0xFFF2E9FA(Code_Near_Call), 0xFFF32B16(Code_Near_Call)
  FFF14194  660F              mov.l   #0, r15
  FFF14196  5B33              movu.b  r3, r3
  FFF14198  2E2F              bra.b   loc_FFF141C7  ; XREF OUT: 0xFFF141C7:loc_FFF141C7
loc_FFF1419A:
  ; XREF IN: 0xFFF141C9(Code_Near_Jump)
  FFF1419A  5824              movu.b  [r2], r4
  FFF1419C  61A4              cmp     #0Ah, r4
  FFF1419E  2806              bge.b   loc_FFF141A4  ; XREF OUT: 0xFFF141A4:loc_FFF141A4
  FFF141A0  714530            add     #30h, r4, r5 ; '0'
  FFF141A3  08                bra.s   loc_FFF141AB  ; XREF OUT: 0xFFF141AB:loc_FFF141AB
loc_FFF141A4:
  ; XREF IN: 0xFFF1419E(Code_Near_Jump)
  FFF141A4  61E4              cmp     #0Eh, r4
  FFF141A6  2809              bge.b   loc_FFF141AF  ; XREF OUT: 0xFFF141AF:loc_FFF141AF
  FFF141A8  714537            add     #37h, r4, r5 ; '7'
loc_FFF141AB:
  ; XREF IN: 0xFFF141A3(Code_Near_Jump)
  FFF141AB  C315              mov.b   r5, [r1]
  FFF141AD  2E14              bra.b   loc_FFF141C1  ; XREF OUT: 0xFFF141C1:loc_FFF141C1
loc_FFF141AF:
  ; XREF IN: 0xFFF141A6(Code_Near_Jump)
  FFF141AF  61E4              cmp     #0Eh, r4
  FFF141B1  1E                bne.s   loc_FFF141B7  ; XREF OUT: 0xFFF141B7:loc_FFF141B7
  FFF141B2  F8142A            mov.b   #2Ah, [r1] ; '*'
  FFF141B5  2E0C              bra.b   loc_FFF141C1  ; XREF OUT: 0xFFF141C1:loc_FFF141C1
loc_FFF141B7:
  ; XREF IN: 0xFFF141B1(Code_Near_Jump)
  FFF141B7  61F4              cmp     #0Fh, r4
  FFF141B9  1D                bne.s   loc_FFF141BE  ; XREF OUT: 0xFFF141BE:loc_FFF141BE
  FFF141BA  F81423            mov.b   #23h, [r1] ; '#'
  FFF141BD  0C                bra.s   loc_FFF141C1  ; XREF OUT: 0xFFF141C1:loc_FFF141C1
loc_FFF141BE:
  ; XREF IN: 0xFFF141B9(Code_Near_Jump)
  FFF141BE  F81420            mov.b   #20h, [r1] ; ' '
loc_FFF141C1:
  ; XREF IN: 0xFFF141AD(Code_Near_Jump), 0xFFF141B5(Code_Near_Jump), 0xFFF141BD(Code_Near_Jump)
  FFF141C1  621F              add     #1, r15
  FFF141C3  6211              add     #1, r1
  FFF141C5  6212              add     #1, r2
loc_FFF141C7:
  ; XREF IN: 0xFFF14198(Code_Near_Jump)
  FFF141C7  473F              cmp     r3, r15
  FFF141C9  29D1              blt.b   loc_FFF1419A  ; XREF OUT: 0xFFF1419A:loc_FFF1419A
  FFF141CB  02                rts
