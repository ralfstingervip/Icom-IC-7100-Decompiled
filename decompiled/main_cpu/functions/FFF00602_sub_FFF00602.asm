; ============================================================================
; Function: sub_FFF00602
; Address:  0xFFF00602 - 0xFFF00614 (size=18 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF008CB (sub_FFF008A2) [Code_Near_Call]
;   <- 0xFFF00ABF (app_reset) [Code_Near_Call]
;   <- 0xFFF00B49 (app_reset) [Code_Near_Call]
;   <- 0xFFF00BEF (app_reset) [Code_Near_Call]
;   <- 0xFFF013BD (sub_FFF01395) [Code_Near_Jump]
;   <- 0xFFF01582 (sub_FFF0156D) [Code_Near_Jump]
; ============================================================================

sub_FFF00602:
  ; XREF IN: 0xFFF008CB(Code_Near_Call), 0xFFF00ABF(Code_Near_Call), 0xFFF00B49(Code_Near_Call), 0xFFF00BEF(Code_Near_Call), 0xFFF013BD(Code_Near_Jump), 0xFFF01582(Code_Near_Jump)
  FFF00602  EF10              mov.l   r1, sp
  FFF00604  6F1E              popm    r1-r14
  FFF00606  FD171E            mvtaclo r14, A0
  FFF00609  7EBE              pop     r14
  FFF0060B  FD170E            mvtachi r14, A0
  FFF0060E  7EE3              popc    fpsw
  FFF00610  6FEF              popm    r14-r15
  FFF00612  7F95              rte
