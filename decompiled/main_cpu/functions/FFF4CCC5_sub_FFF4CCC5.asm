; ============================================================================
; Function: sub_FFF4CCC5
; Address:  0xFFF4CCC5 - 0xFFF4CD00 (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CF0C (sub_FFF4CEA3) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4D29D (sub_FFF4D29D) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF4CCA9 (sub_FFF4CCA9) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
; ============================================================================

sub_FFF4CCC5:
  ; XREF IN: 0xFFF4CF0C(Code_Near_Call)
  FFF4CCC5  6E67              pushm   r6-r7
  FFF4CCC7  6080              sub     #8, sp
  FFF4CCC9  EF17              mov.l   r1, r7
  FFF4CCCB  5B26              movu.b  r2, r6
  FFF4CCCD  39D005            bsr.w   sub_FFF4D29D  ; XREF OUT: 0xFFF4D29D:sub_FFF4D29D
  FFF4CCD0  6683              mov.l   #8, r3
  FFF4CCD2  EF72              mov.l   r7, r2
  FFF4CCD4  7F8F              smovf
  FFF4CCD6  7556FF            cmp     #-1, r6
  FFF4CCD9  2018              beq.b   loc_FFF4CCF1  ; XREF OUT: 0xFFF4CCF1:loc_FFF4CCF1
  FFF4CCDB  EF01              mov.l   sp, r1
  FFF4CCDD  EF62              mov.l   r6, r2
  FFF4CCDF  0556E100          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF4CCE3  B18D              movu.b  8+var_1[sp], r5
  FFF4CCE5  457507            cmp     7[r7], r5
  FFF4CCE8  19                bne.s   loc_FFF4CCF1  ; XREF OUT: 0xFFF4CCF1:loc_FFF4CCF1
  FFF4CCE9  EF61              mov.l   r6, r1
  FFF4CCEB  39BEFF            bsr.w   sub_FFF4CCA9  ; XREF OUT: 0xFFF4CCA9:sub_FFF4CCA9
  FFF4CCEE  3F6704            rtsd    #10h, r6-r7
loc_FFF4CCF1:
  ; XREF IN: 0xFFF4CCD9(Code_Near_Jump), 0xFFF4CCE8(Code_Near_Jump)
  FFF4CCF1  6651              mov.l   #5, r1
  FFF4CCF3  39F604            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4CCF6  399905            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4CCF9  05F122FF          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
  FFF4CCFD  3F6704            rtsd    #10h, r6-r7
