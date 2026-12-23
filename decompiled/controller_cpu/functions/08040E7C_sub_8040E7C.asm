; ============================================================================
; Function: sub_8040E7C
; Address:  0x08040E7C - 0x08040E86 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0x080450DA (sub_80450D0) [Code_Near_Call]
;   <- 0x080450F8 (sub_80450E4) [Code_Near_Call]
; ============================================================================

sub_8040E7C:
  ; XREF IN: 0x080450DA(Code_Near_Call), 0x080450F8(Code_Near_Call)
  08040E7C  00F00100          AND.W   R0, R0, #1
  08040E80  80F31088          MSR.W   PRIMASK, R0
  08040E84  7047              BX      LR
