; ============================================================================
; Function: sub_FFF5A11B
; Address:  0xFFF5A11B - 0xFFF5A131 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A011 (sub_FFF59FCD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A11B:
  ; XREF IN: 0xFFF5A011(Code_Near_Call)
  FFF5A11B  60C0              sub     #0Ch, sp
  FFF5A11D  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF5A11F  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A122  3D010B            mov.w   #0Bh, 0Ch+var_A[sp]
  FFF5A125  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5A127  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A129  EF01              mov.l   sp, r1
  FFF5A12B  05BA4DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A12F  6703              rtsd    #3
