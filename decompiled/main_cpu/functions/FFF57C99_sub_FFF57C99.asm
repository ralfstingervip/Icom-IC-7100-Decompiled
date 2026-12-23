; ============================================================================
; Function: sub_FFF57C99
; Address:  0xFFF57C99 - 0xFFF57CB4 (size=27 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF582B3 (sub_FFF582CB) [Code_Near_Call]
;   <- 0xFFF58309 (sub_FFF58328) [Code_Near_Call]
;   <- 0xFFF58362 (sub_FFF58381) [Code_Near_Call]
;   <- 0xFFF5840F (sub_FFF58405) [Code_Near_Call]
;   <- 0xFFF584C6 (sub_FFF5901C) [Code_Near_Call]
;   <- 0xFFF584EE (sub_FFF584E1) [Code_Near_Call]
;   <- 0xFFF58530 (sub_FFF5852C) [Code_Near_Call]
;   <- 0xFFF5855F (sub_FFF58559) [Code_Near_Call]
;   <- 0xFFF58576 (sub_FFF58574) [Code_Near_Call]
;   <- 0xFFF585C4 (sub_FFF585BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57C8E (sub_FFF57C8E) [Code_Near_Call]
; ============================================================================

sub_FFF57C99:
  ; XREF IN: 0xFFF582B3(Code_Near_Call), 0xFFF58309(Code_Near_Call), 0xFFF58362(Code_Near_Call), 0xFFF5840F(Code_Near_Call), 0xFFF584C6(Code_Near_Call), 0xFFF584EE(Code_Near_Call), 0xFFF58530(Code_Near_Call), 0xFFF5855F(Code_Near_Call), ... (+2)
  FFF57C99  FB52C40F0000      mov.l   #byte_FC4, r5  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57C9F  5A51B802          movu.b  2B8h[r5], r1
  FFF57CA3  39EBFF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CA6  EF15              mov.l   r1, r5
  FFF57CA8  FB12C40F0000      mov.l   #byte_FC4, r1  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57CAE  751574            mul     #74h, r5 ; 't'
  FFF57CB1  4B51              add     r5, r1
  FFF57CB3  02                rts
