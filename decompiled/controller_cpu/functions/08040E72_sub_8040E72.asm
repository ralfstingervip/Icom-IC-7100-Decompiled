; ============================================================================
; Function: sub_8040E72
; Address:  0x08040E72 - 0x08040E7C (size=10 bytes, chunks=1)
; Callers (3):
;   <- 0x080333F8 (sub_80333F0) [Code_Near_Call]
;   <- 0x080450D2 (sub_80450D0) [Code_Near_Call]
;   <- 0x080450E8 (sub_80450E4) [Code_Near_Call]
; ============================================================================

sub_8040E72:
  ; XREF IN: 0x080333F8(Code_Near_Call), 0x080450D2(Code_Near_Call), 0x080450E8(Code_Near_Call)
  08040E72  EFF31080          MRS.W   R0, PRIMASK
  08040E76  00F00100          AND.W   R0, R0, #1
  08040E7A  7047              BX      LR
