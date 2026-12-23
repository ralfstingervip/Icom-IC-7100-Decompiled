; ============================================================================
; Function: sub_FFF7030A
; Address:  0xFFF7030A - 0xFFF70319 (size=15 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF70EB9 (sub_FFF70E8D) [Code_Near_Call]
;   <- 0xFFF70ECD (sub_FFF70E8D) [Code_Near_Call]
;   <- 0xFFF70EDE (sub_FFF70E8D) [Code_Near_Call]
;   <- 0xFFF70EF2 (sub_FFF70E8D) [Code_Near_Jump]
;   <- 0xFFF70FFD (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF7101E (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF7103E (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF710A8 (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF710C9 (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF710E9 (sub_FFF71066) [Code_Near_Call]
; ============================================================================

sub_FFF7030A:
  ; XREF IN: 0xFFF70EB9(Code_Near_Call), 0xFFF70ECD(Code_Near_Call), 0xFFF70EDE(Code_Near_Call), 0xFFF70EF2(Code_Near_Jump), 0xFFF70FFD(Code_Near_Call), 0xFFF7101E(Code_Near_Call), 0xFFF7103E(Code_Near_Call), 0xFFF710A8(Code_Near_Call), ... (+2)
  FFF7030A  EF14              mov.l   r1, r4
  FFF7030C  0E                bra.s   loc_FFF70312  ; XREF OUT: 0xFFF70312:loc_FFF70312
loc_FFF7030D:
  ; XREF IN: 0xFFF70316(Code_Near_Jump)
  FFF7030D  FD2042            mov.b   r2, [r4+]
  FFF70310  6013              sub     #1, r3
loc_FFF70312:
  ; XREF IN: 0xFFF7030C(Code_Near_Jump)
  FFF70312  5F33              movu.w  r3, r3
  FFF70314  6103              cmp     #0, r3
  FFF70316  2AF7              bgt.b   loc_FFF7030D  ; XREF OUT: 0xFFF7030D:loc_FFF7030D
  FFF70318  02                rts
