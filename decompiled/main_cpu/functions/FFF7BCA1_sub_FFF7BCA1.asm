; ============================================================================
; Function: sub_FFF7BCA1
; Address:  0xFFF7BCA1 - 0xFFF7BCD1 (size=48 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF1779A (sub_FFF1769D) [Code_Near_Call]
;   <- 0xFFF19C0E (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF40697 (sub_FFF4068F) [Code_Near_Call]
;   <- 0xFFF5B1B3 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B1C1 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B200 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B20E (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B24D (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B25B (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B29A (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2A8 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C809 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C818 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C85F (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C86E (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C8FC (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C941 (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF7BCA1:
  ; XREF IN: 0xFFF1779A(Code_Near_Call), 0xFFF19C0E(Code_Near_Call), 0xFFF40697(Code_Near_Call), 0xFFF5B1B3(Code_Near_Call), 0xFFF5B1C1(Code_Near_Call), 0xFFF5B200(Code_Near_Call), 0xFFF5B20E(Code_Near_Call), 0xFFF5B24D(Code_Near_Call), ... (+9)
  FFF7BCA1  6101              cmp     #0, r1
  FFF7BCA3  202B              beq.b   loc_FFF7BCCE  ; XREF OUT: 0xFFF7BCCE:loc_FFF7BCCE
  FFF7BCA5  FB3A1F04          mov.l   #41Fh, r3
loc_FFF7BCA9:
  ; XREF IN: 0xFFF7BCC1(Code_Near_Jump)
  FFF7BCA9  6013              sub     #1, r3
  FFF7BCAB  6C11              shll    #1, r1
  FFF7BCAD  2216              bgeu.b  loc_FFF7BCC3  ; XREF OUT: 0xFFF7BCC3:loc_FFF7BCC3
  FFF7BCAF  6013              sub     #1, r3
  FFF7BCB1  6C11              shll    #1, r1
  FFF7BCB3  2210              bgeu.b  loc_FFF7BCC3  ; XREF OUT: 0xFFF7BCC3:loc_FFF7BCC3
  FFF7BCB5  6013              sub     #1, r3
  FFF7BCB7  6C11              shll    #1, r1
  FFF7BCB9  220A              bgeu.b  loc_FFF7BCC3  ; XREF OUT: 0xFFF7BCC3:loc_FFF7BCC3
  FFF7BCBB  6013              sub     #1, r3
  FFF7BCBD  6C11              shll    #1, r1
  FFF7BCBF  2204              bgeu.b  loc_FFF7BCC3  ; XREF OUT: 0xFFF7BCC3:loc_FFF7BCC3
  FFF7BCC1  2EE8              bra.b   loc_FFF7BCA9  ; XREF OUT: 0xFFF7BCA9:loc_FFF7BCA9
loc_FFF7BCC3:
  ; XREF IN: 0xFFF7BCAD(Code_Near_Jump), 0xFFF7BCB3(Code_Near_Jump), 0xFFF7BCB9(Code_Near_Jump), 0xFFF7BCBF(Code_Near_Jump)
  FFF7BCC3  EF12              mov.l   r1, r2
  FFF7BCC5  6D41              shll    #14h, r1
  FFF7BCC7  68C2              shlr    #0Ch, r2
  FFF7BCC9  6D43              shll    #14h, r3
  FFF7BCCB  5732              or      r3, r2
  FFF7BCCD  02                rts
loc_FFF7BCCE:
  ; XREF IN: 0xFFF7BCA3(Code_Near_Jump)
  FFF7BCCE  6602              mov.l   #0, r2
  FFF7BCD0  02                rts
