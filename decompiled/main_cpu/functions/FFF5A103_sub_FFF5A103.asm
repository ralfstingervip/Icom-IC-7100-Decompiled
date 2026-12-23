; ============================================================================
; Function: sub_FFF5A103
; Address:  0xFFF5A103 - 0xFFF5A11B (size=24 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5A37E (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A4A7 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A5A7 (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A103:
  ; XREF IN: 0xFFF5A37E(Code_Near_Call), 0xFFF5A4A7(Code_Near_Call), 0xFFF5A5A7(Code_Near_Call)
  FFF5A103  60C0              sub     #0Ch, sp
  FFF5A105  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF5A107  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A10A  F909010A01        mov.w   #10Ah, 0Ch+var_A[sp]
  FFF5A10F  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5A111  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A113  EF01              mov.l   sp, r1
  FFF5A115  05D04DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A119  6703              rtsd    #3
