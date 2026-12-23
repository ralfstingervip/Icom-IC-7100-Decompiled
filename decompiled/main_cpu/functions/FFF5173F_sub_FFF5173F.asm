; ============================================================================
; Function: sub_FFF5173F
; Address:  0xFFF5173F - 0xFFF51787 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9F2 (sub_FFF3B9F2) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DAAE (sub_FFF2DAAE) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF5173F:
  ; XREF IN: 0xFFF3B9F2(Code_Near_Jump)
  FFF5173F  60C0              sub     #0Ch, sp
  FFF51741  6040              sub     #4, sp
  FFF51743  F80400            mov.b   #0, 10h+var_10[sp]
  FFF51746  710404            add     #10h+var_C, sp, r4
  FFF51749  710308            add     #10h+var_8, sp, r3
  FFF5174C  FB22A20D0000      mov.l   #byte_DA2, r2  ; XREF OUT: 0x00000DA2:byte_DA2
  FFF51752  6601              mov.l   #0, r1
  FFF51754  055AC3FD          bsr.a   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF51758  FB521517F5FF      mov.l   #sub_FFF51715, r5  ; XREF OUT: 0xFFF51715:sub_FFF51715
  FFF5175E  C10004            mov.b   10h+var_C[sp], 10h+var_10[sp]
  FFF51761  7EA5              push.l  r5
  FFF51763  FB5258DDF2FF      mov.l   #sub_FFF2DD58, r5  ; XREF OUT: 0xFFF2DD58:sub_FFF2DD58
  FFF51769  7EA5              push.l  r5
  FFF5176B  6040              sub     #4, sp
  FFF5176D  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF51773  59529A            movu.b  9Ah[r5], r2
  FFF51776  F8090606          mov.w   #606h, 1Ch+var_1C[sp]
  FFF5177A  6604              mov.l   #0, r4
  FFF5177C  710314            add     #1Ch+var_8, sp, r3
  FFF5177F  66A1              mov.l   #0Ah, r1
  FFF51781  05D93EFC          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF51785  6707              rtsd    #7
