; ============================================================================
; Function: sub_FFF5A149
; Address:  0xFFF5A149 - 0xFFF5A161 (size=24 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF59B37 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B50 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B6D (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B80 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59BE5 (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59C48 (sub_FFF59C15) [Code_Near_Call]
;   <- 0xFFF5A197 (sub_FFF5A179) [Code_Near_Jump]
;   <- 0xFFF5A269 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A2B2 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A3CA (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A42D (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A4E1 (sub_FFF5A4AD) [Code_Near_Call]
;   <- 0xFFF5A544 (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A149:
  ; XREF IN: 0xFFF59B37(Code_Near_Call), 0xFFF59B50(Code_Near_Call), 0xFFF59B6D(Code_Near_Call), 0xFFF59B80(Code_Near_Call), 0xFFF59BE5(Code_Near_Call), 0xFFF59C48(Code_Near_Call), 0xFFF5A197(Code_Near_Jump), 0xFFF5A269(Code_Near_Call), ... (+5)
  FFF5A149  60C0              sub     #0Ch, sp
  FFF5A14B  6605              mov.l   #0, r5
  FFF5A14D  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF5A14F  800D              mov.b   r5, 0Ch+var_B[sp]
  FFF5A151  8085              mov.b   r5, 0Ch+var_A[sp]
  FFF5A153  808B              mov.b   r3, 0Ch+var_9[sp]
  FFF5A155  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5A157  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A159  EF01              mov.l   sp, r1
  FFF5A15B  058A4DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A15F  6703              rtsd    #3
