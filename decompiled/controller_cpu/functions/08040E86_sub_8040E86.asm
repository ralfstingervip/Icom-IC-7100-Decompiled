; ============================================================================
; Function: sub_8040E86
; Address:  0x08040E86 - 0x08040E8C (size=6 bytes, chunks=1)
; Callers (2):
;   <- 0x080333F2 (sub_80333F0) [Code_Near_Call]
;   <- 0x080450F0 (sub_80450E4) [Code_Near_Call]
; ============================================================================

sub_8040E86:
  ; XREF IN: 0x080333F2(Code_Near_Call), 0x080450F0(Code_Near_Call)
  08040E86  EFF31180          MRS.W   R0, BASEPRI
  08040E8A  7047              BX      LR
