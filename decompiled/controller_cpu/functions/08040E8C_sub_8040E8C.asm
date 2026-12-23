; ============================================================================
; Function: sub_8040E8C
; Address:  0x08040E8C - 0x08040E94 (size=8 bytes, chunks=1)
; Callers (3):
;   <- 0x08033402 (sub_80333F0) [Code_Near_Call]
;   <- 0x08033432 (sub_803340E) [Code_Near_Call]
;   <- 0x08033446 (sub_803343A) [Code_Near_Call]
; ============================================================================

sub_8040E8C:
  ; XREF IN: 0x08033402(Code_Near_Call), 0x08033432(Code_Near_Call), 0x08033446(Code_Near_Call)
  08040E8C  00BF              NOP
  08040E8E  80F31188          MSR.W   BASEPRI, R0
  08040E92  7047              BX      LR
