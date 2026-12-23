; ============================================================================
; Function: sub_FFF45457
; Address:  0xFFF45457 - 0xFFF45465 (size=14 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF43E09 (sub_FFF43DFA) [Code_Near_Call]
;   <- 0xFFF44201 (sub_FFF441E1) [Code_Near_Call]
;   <- 0xFFF442D5 (sub_FFF442C2) [Code_Near_Call]
;   <- 0xFFF447E0 (sub_FFF44799) [Code_Near_Call]
; ============================================================================

sub_FFF45457:
  ; XREF IN: 0xFFF43E09(Code_Near_Call), 0xFFF44201(Code_Near_Call), 0xFFF442D5(Code_Near_Call), 0xFFF447E0(Code_Near_Call)
  FFF45457  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF4545D  F451              btst    #1, [r5].b
  FFF4545F  FCDB52            scgeu.l r5
  FFF45462  EF51              mov.l   r5, r1
  FFF45464  02                rts
