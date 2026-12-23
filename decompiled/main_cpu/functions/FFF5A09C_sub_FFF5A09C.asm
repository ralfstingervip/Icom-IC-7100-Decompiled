; ============================================================================
; Function: sub_FFF5A09C
; Address:  0xFFF5A09C - 0xFFF5A0B5 (size=25 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF59A98 (sub_FFF59A76) [Code_Near_Call]
;   <- 0xFFF59AB5 (sub_FFF59A9E) [Code_Near_Jump]
;   <- 0xFFF59F17 (sub_FFF59EF6) [Code_Near_Call]
;   <- 0xFFF5A2DE (sub_FFF5A21E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A09C:
  ; XREF IN: 0xFFF59A98(Code_Near_Call), 0xFFF59AB5(Code_Near_Jump), 0xFFF59F17(Code_Near_Call), 0xFFF5A2DE(Code_Near_Call)
  FFF5A09C  60C0              sub     #0Ch, sp
  FFF5A09E  C302              mov.b   r2, 0Ch+var_C[sp]
  FFF5A0A0  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A0A3  F909010801        mov.w   #108h, 0Ch+var_A[sp]
  FFF5A0A8  3C0400            mov.b   #0, 0Ch+var_8[sp]
  FFF5A0AB  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A0AD  EF01              mov.l   sp, r1
  FFF5A0AF  05364EFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A0B3  6703              rtsd    #3
