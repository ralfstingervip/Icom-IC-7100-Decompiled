; ============================================================================
; Function: sub_FFF0AB97
; Address:  0xFFF0AB97 - 0xFFF0ABC9 (size=50 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF0ABF3 (sub_FFF0ABEF) [Code_Near_Call]
;   <- 0xFFF0AC15 (sub_FFF0AC11) [Code_Near_Call]
;   <- 0xFFF0AC3C (sub_FFF0AC37) [Code_Near_Call]
;   <- 0xFFF0AC4E (sub_FFF0AC49) [Code_Near_Call]
;   <- 0xFFF0AC67 (sub_FFF0AC5C) [Code_Near_Call]
;   <- 0xFFF0AC85 (sub_FFF0AC7A) [Code_Near_Call]
;   <- 0xFFF0ACA3 (sub_FFF0AC98) [Code_Near_Call]
;   <- 0xFFF0ACC2 (sub_FFF0ACBA) [Code_Near_Call]
;   <- 0xFFF0BA78 (sub_FFF0BA65) [Code_Near_Call]
; ============================================================================

sub_FFF0AB97:
  ; XREF IN: 0xFFF0ABF3(Code_Near_Call), 0xFFF0AC15(Code_Near_Call), 0xFFF0AC3C(Code_Near_Call), 0xFFF0AC4E(Code_Near_Call), 0xFFF0AC67(Code_Near_Call), 0xFFF0AC85(Code_Near_Call), 0xFFF0ACA3(Code_Near_Call), 0xFFF0ACC2(Code_Near_Call), ... (+1)
  FFF0AB97  FB42448A0000      mov.l   #byte_8A44, r4  ; XREF OUT: 0x00008A44:byte_8A44
  FFF0AB9D  7545FE            mov.l   #-2, r5
  FFF0ABA0  FD2045            mov.b   r5, [r4+]
  FFF0ABA3  5B22              movu.b  r2, r2
  FFF0ABA5  FD2045            mov.b   r5, [r4+]
  FFF0ABA8  7552FF            cmp     #-1, r2
  FFF0ABAB  19                bne.s   loc_FFF0ABB4  ; XREF OUT: 0xFFF0ABB4:loc_FFF0ABB4
  FFF0ABAC  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0ABB2  5852              movu.b  [r5], r2
loc_FFF0ABB4:
  ; XREF IN: 0xFFF0ABAB(Code_Near_Jump)
  FFF0ABB4  FD2042            mov.b   r2, [r4+]
  FFF0ABB7  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0ABBD  59356A            movu.b  6Ah[r3], r5
  FFF0ABC0  FD2045            mov.b   r5, [r4+]
  FFF0ABC3  C341              mov.b   r1, [r4]
  FFF0ABC5  714101            add     #1, r4, r1
  FFF0ABC8  02                rts
