; ============================================================================
; Function: sub_FFF727D7
; Address:  0xFFF727D7 - 0xFFF72823 (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF755CE (sub_FFF755A8) [Code_Near_Call]
;   <- 0xFFF75862 (sub_FFF7572D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7271A (sub_FFF7271A) [Code_Near_Call]
; ============================================================================

sub_FFF727D7:
  ; XREF IN: 0xFFF755CE(Code_Near_Call), 0xFFF75862(Code_Near_Call)
  FFF727D7  6E69              pushm   r6-r9
  FFF727D9  6040              sub     #4, sp
  FFF727DB  A915              mov.l   10h[r1], r5
  FFF727DD  EF29              mov.l   r2, r9
  FFF727DF  EF17              mov.l   r1, r7
  FFF727E1  ED180D            mov.l   34h[r1], r8
  FFF727E4  6105              cmp     #0, r5
  FFF727E6  202A              beq.b   loc_FFF72810  ; XREF OUT: 0xFFF72810:loc_FFF72810
  FFF727E8  6606              mov.l   #0, r6
  FFF727EA  2E0E              bra.b   loc_FFF727F8  ; XREF OUT: 0xFFF727F8:loc_FFF727F8
loc_FFF727EC:
  ; XREF IN: 0xFFF72803(Code_Near_Jump)
  FFF727EC  EC05              mov.l   4+var_4[sp], r5
  FFF727EE  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF727F4  2011              beq.b   loc_FFF72805  ; XREF OUT: 0xFFF72805:loc_FFF72805
  FFF727F6  6216              add     #1, r6
loc_FFF727F8:
  ; XREF IN: 0xFFF727EA(Code_Near_Jump)
  FFF727F8  EF71              mov.l   r7, r1
  FFF727FA  EF62              mov.l   r6, r2
  FFF727FC  EF03              mov.l   sp, r3
  FFF727FE  391CFF            bsr.w   sub_FFF7271A  ; XREF OUT: 0xFFF7271A:sub_FFF7271A
  FFF72801  6101              cmp     #0, r1
  FFF72803  20E9              beq.b   loc_FFF727EC  ; XREF OUT: 0xFFF727EC:loc_FFF727EC
loc_FFF72805:
  ; XREF IN: 0xFFF727F4(Code_Near_Jump)
  FFF72805  598547            movu.b  47h[r8], r5
  FFF72808  FD6256            shll    r5, r6
  FFF7280B  E396              mov.l   r6, [r9]
  FFF7280D  3F6905            rtsd    #14h, r6-r9
loc_FFF72810:
  ; XREF IN: 0xFFF727E6(Code_Near_Jump)
  FFF72810  ED841E            mov.l   78h[r8], r4
  FFF72813  6601              mov.l   #0, r1
  FFF72815  ED4524            mov.l   90h[r4], r5
  FFF72818  598446            movu.b  46h[r8], r4
  FFF7281B  FD6245            shll    r4, r5
  FFF7281E  E395              mov.l   r5, [r9]
  FFF72820  3F6905            rtsd    #14h, r6-r9
