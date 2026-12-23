; ============================================================================
; Function: sub_FFF5850B
; Address:  0xFFF5850B - 0xFFF5852C (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55E01 (sub_FFF55DAF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57C19 (sub_FFF57C19) [Code_Near_Call]
;   -> 0xFFF584E1 (sub_FFF584E1) [Code_Near_Call]
; ============================================================================

sub_FFF5850B:
  ; XREF IN: 0xFFF55E01(Code_Near_Call)
  FFF5850B  6E69              pushm   r6-r9
  FFF5850D  EF19              mov.l   r1, r9
  FFF5850F  6641              mov.l   #4, r1
  FFF58511  EF28              mov.l   r2, r8
  FFF58513  EF37              mov.l   r3, r7
  FFF58515  EF46              mov.l   r4, r6
  FFF58517  3902F7            bsr.w   sub_FFF57C19  ; XREF OUT: 0xFFF57C19:sub_FFF57C19
  FFF5851A  6040              sub     #4, sp
  FFF5851C  C306              mov.b   r6, 4+var_4[sp]
  FFF5851E  6661              mov.l   #6, r1
  FFF58520  EF92              mov.l   r9, r2
  FFF58522  5B83              movu.b  r8, r3
  FFF58524  5B74              movu.b  r7, r4
  FFF58526  39BBFF            bsr.w   sub_FFF584E1  ; XREF OUT: 0xFFF584E1:sub_FFF584E1
  FFF58529  3F6905            rtsd    #14h, r6-r9
