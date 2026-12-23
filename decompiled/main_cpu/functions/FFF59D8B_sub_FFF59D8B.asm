; ============================================================================
; Function: sub_FFF59D8B
; Address:  0xFFF59D8B - 0xFFF59DA0 (size=21 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF59A7C (sub_FFF59A76) [Code_Near_Call]
;   <- 0xFFF59E16 (sub_FFF59E12) [Code_Near_Call]
;   <- 0xFFF59E37 (sub_FFF59E33) [Code_Near_Call]
;   <- 0xFFF59FE2 (sub_FFF59FCD) [Code_Near_Call]
;   <- 0xFFF5A1E3 (sub_FFF5A1D4) [Code_Near_Call]
;   <- 0xFFF5A246 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A2E3 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A3B2 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A4C9 (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59D35 (sub_FFF59D35) [Code_Near_Call]
; ============================================================================

sub_FFF59D8B:
  ; XREF IN: 0xFFF59A7C(Code_Near_Call), 0xFFF59E16(Code_Near_Call), 0xFFF59E37(Code_Near_Call), 0xFFF59FE2(Code_Near_Call), 0xFFF5A1E3(Code_Near_Call), 0xFFF5A246(Code_Near_Call), 0xFFF5A2E3(Code_Near_Call), 0xFFF5A3B2(Code_Near_Call), ... (+1)
  FFF59D8B  EF13              mov.l   r1, r3
  FFF59D8D  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59D93  754232            mov.l   #32h, r2 ; '2'
  FFF59D96  5B33              movu.b  r3, r3
  FFF59D98  399DFF            bsr.w   sub_FFF59D35  ; XREF OUT: 0xFFF59D35:sub_FFF59D35
  FFF59D9B  6011              sub     #1, r1
  FFF59D9D  5B11              movu.b  r1, r1
  FFF59D9F  02                rts
