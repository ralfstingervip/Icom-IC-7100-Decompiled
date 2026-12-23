; ============================================================================
; Function: sub_FFF3C2D6
; Address:  0xFFF3C2D6 - 0xFFF3C2E8 (size=18 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF156D7 (sub_FFF156B8) [Code_Near_Call]
;   <- 0xFFF169FD (sub_FFF16962) [Code_Near_Call]
;   <- 0xFFF1F818 (sub_FFF1F80B) [Code_Near_Call]
;   <- 0xFFF341F2 (sub_FFF341EE) [Code_Near_Jump]
;   <- 0xFFF3425F (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF342F3 (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF34378 (sub_FFF34336) [Code_Near_Call]
;   <- 0xFFF3446B (sub_FFF34425) [Code_Near_Call]
;   <- 0xFFF347AF (sub_FFF34799) [Code_Near_Jump]
;   <- 0xFFF3C32F (sub_FFF3C31E) [Code_Near_Call]
;   <- 0xFFF3C37C (sub_FFF3C37C) [Code_Near_Call]
;   <- 0xFFF3C392 (sub_FFF3C392) [Code_Near_Call]
;   <- 0xFFF436DF (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF4B8B7 (sub_FFF380FB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF3C2D6:
  ; XREF IN: 0xFFF156D7(Code_Near_Call), 0xFFF169FD(Code_Near_Call), 0xFFF1F818(Code_Near_Call), 0xFFF341F2(Code_Near_Jump), 0xFFF3425F(Code_Near_Call), 0xFFF342F3(Code_Near_Call), 0xFFF34378(Code_Near_Call), 0xFFF3446B(Code_Near_Call), ... (+6)
  FFF3C2D6  0C                bra.s   loc_FFF3C2DA  ; XREF OUT: 0xFFF3C2DA:loc_FFF3C2DA
loc_FFF3C2D7:
  ; XREF IN: 0xFFF3C2E5(Code_Near_Jump)
  FFF3C2D7  3998FC            bsr.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C2DA:
  ; XREF IN: 0xFFF3C2D6(Code_Near_Jump)
  FFF3C2DA  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C2E0  594525            movu.b  25h[r4], r5
  FFF3C2E3  6105              cmp     #0, r5
  FFF3C2E5  21F2              bne.b   loc_FFF3C2D7  ; XREF OUT: 0xFFF3C2D7:loc_FFF3C2D7
  FFF3C2E7  02                rts
