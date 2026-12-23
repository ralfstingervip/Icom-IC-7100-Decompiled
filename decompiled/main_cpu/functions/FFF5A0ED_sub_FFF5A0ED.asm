; ============================================================================
; Function: sub_FFF5A0ED
; Address:  0xFFF5A0ED - 0xFFF5A103 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A005 (sub_FFF59FCD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A0ED:
  ; XREF IN: 0xFFF5A005(Code_Near_Call)
  FFF5A0ED  60C0              sub     #0Ch, sp
  FFF5A0EF  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF5A0F1  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A0F4  3D010A            mov.w   #0Ah, 0Ch+var_A[sp]
  FFF5A0F7  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5A0F9  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A0FB  EF01              mov.l   sp, r1
  FFF5A0FD  05E84DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A101  6703              rtsd    #3
