; ============================================================================
; Function: sub_FFF5A0B5
; Address:  0xFFF5A0B5 - 0xFFF5A0CF (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF59B27 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF5A187 (sub_FFF5A179) [Code_Near_Call]
;   <- 0xFFF5A2EE (sub_FFF5A21E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A0B5:
  ; XREF IN: 0xFFF59B27(Code_Near_Call), 0xFFF5A187(Code_Near_Call), 0xFFF5A2EE(Code_Near_Call)
  FFF5A0B5  7100F0            add     #-10h, sp, sp
  FFF5A0B8  8102              mov.b   r2, 10h+var_C[sp]
  FFF5A0BA  3C0500            mov.b   #0, 10h+var_B[sp]
  FFF5A0BD  3D0309            mov.w   #9, 10h+var_A[sp]
  FFF5A0C0  8201              mov.b   r1, 10h+var_8[sp]
  FFF5A0C2  A088              mov.l   sp, 10h+var_4[sp]
  FFF5A0C4  710104            add     #10h+var_C, sp, r1
  FFF5A0C7  051E4EFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A0CB  5801              movu.b  10h+var_10[sp], r1
  FFF5A0CD  6704              rtsd    #4
