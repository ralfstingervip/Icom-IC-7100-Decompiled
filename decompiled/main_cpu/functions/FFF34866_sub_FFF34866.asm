; ============================================================================
; Function: sub_FFF34866
; Address:  0xFFF34866 - 0xFFF348C8 (size=98 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF348DA (sub_FFF348C8) [Code_Near_Jump]
;   <- 0xFFF3490D (sub_FFF348E3) [Code_Near_Jump]
;   <- 0xFFF34935 (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF34989 (sub_FFF34987) [Code_Near_Jump]
;   <- 0xFFF3498E (sub_FFF3498C) [Code_Near_Jump]
; Callees (9):
;   -> 0xFFF5595C (sub_FFF5595C) [Code_Near_Call]
;   -> 0xFFF559A9 (sub_FFF559A9) [Code_Near_Call]
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF54D93 (sub_FFF54D93) [Code_Near_Call]
;   -> 0xFFF54D69 (sub_FFF54D69) [Code_Near_Call]
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF34866:
  ; XREF IN: 0xFFF348DA(Code_Near_Jump), 0xFFF3490D(Code_Near_Jump), 0xFFF34935(Code_Near_Call), 0xFFF34989(Code_Near_Jump), 0xFFF3498E(Code_Near_Jump)
  FFF34866  6E68              pushm   r6-r8
  FFF34868  60C0              sub     #0Ch, sp
  FFF3486A  5B18              movu.b  r1, r8
  FFF3486C  6606              mov.l   #0, r6
  FFF3486E  EF67              mov.l   r6, r7
  FFF34870  6128              cmp     #2, r8
  FFF34872  17                beq.s   loc_FFF34879  ; XREF OUT: 0xFFF34879:loc_FFF34879
  FFF34873  6138              cmp     #3, r8
  FFF34875  200C              beq.b   loc_FFF34881  ; XREF OUT: 0xFFF34881:loc_FFF34881
  FFF34877  2E16              bra.b   loc_FFF3488D  ; XREF OUT: 0xFFF3488D:loc_FFF3488D
loc_FFF34879:
  ; XREF IN: 0xFFF34872(Code_Near_Jump)
  FFF34879  05E31002          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF3487D  EF16              mov.l   r1, r6
  FFF3487F  2E0E              bra.b   loc_FFF3488D  ; XREF OUT: 0xFFF3488D:loc_FFF3488D
loc_FFF34881:
  ; XREF IN: 0xFFF34875(Code_Near_Jump)
  FFF34881  05DB1002          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF34885  EF16              mov.l   r1, r6
  FFF34887  05221102          bsr.a   sub_FFF559A9  ; XREF OUT: 0xFFF559A9:sub_FFF559A9
  FFF3488B  EF17              mov.l   r1, r7
loc_FFF3488D:
  ; XREF IN: 0xFFF34877(Code_Near_Jump), 0xFFF3487F(Code_Near_Jump)
  FFF3488D  EF03              mov.l   sp, r3
  FFF3488F  710204            add     #0Ch+var_8, sp, r2
  FFF34892  710108            add     #0Ch+var_4, sp, r1
  FFF34895  058E1C02          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF34899  450808            cmp     0Ch+var_4[sp], r8
  FFF3489C  18                bne.s   loc_FFF348A4  ; XREF OUT: 0xFFF348A4:loc_FFF348A4
  FFF3489D  450604            cmp     0Ch+var_8[sp], r6
  FFF348A0  1C                bne.s   loc_FFF348A4  ; XREF OUT: 0xFFF348A4:loc_FFF348A4
  FFF348A1  4407              cmp     0Ch+var_C[sp], r7
  FFF348A3  11                beq.s   loc_FFF348AC  ; XREF OUT: 0xFFF348AC:loc_FFF348AC
loc_FFF348A4:
  ; XREF IN: 0xFFF3489C(Code_Near_Jump), 0xFFF348A0(Code_Near_Jump)
  FFF348A4  05EF0402          bsr.a   sub_FFF54D93  ; XREF OUT: 0xFFF54D93:sub_FFF54D93
  FFF348A8  05C10402          bsr.a   sub_FFF54D69  ; XREF OUT: 0xFFF54D69:sub_FFF54D69
loc_FFF348AC:
  ; XREF IN: 0xFFF348A3(Code_Near_Jump)
  FFF348AC  EF81              mov.l   r8, r1
  FFF348AE  EF62              mov.l   r6, r2
  FFF348B0  EF73              mov.l   r7, r3
  FFF348B2  05F27602          bsr.a   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF348B6  05650402          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
  FFF348BA  75415B            mov.l   #5Bh, r1 ; '['
  FFF348BD  05437A00          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF348C1  05AE7600          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF348C5  3F6806            rtsd    #18h, r6-r8
