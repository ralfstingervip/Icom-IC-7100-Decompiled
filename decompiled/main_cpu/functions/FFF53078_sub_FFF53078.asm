; ============================================================================
; Function: sub_FFF53078
; Address:  0xFFF53078 - 0xFFF5308B (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BC19 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF534D8 (sub_FFF534D8) [Code_Near_Call]
;   -> 0xFFF53473 (sub_FFF53473) [Code_Near_Call]
;   -> 0xFFF533BF (sub_FFF533BF) [Code_Near_Jump]
; ============================================================================

sub_FFF53078:
  ; XREF IN: 0xFFF2BC19(Code_Near_Call)
  FFF53078  5F11              movu.w  r1, r1
  FFF5307A  395E04            bsr.w   sub_FFF534D8  ; XREF OUT: 0xFFF534D8:sub_FFF534D8
  FFF5307D  EF12              mov.l   r1, r2
  FFF5307F  FB1263EB0000      mov.l   #byte_EB63, r1  ; XREF OUT: 0x0000EB63:byte_EB63
  FFF53085  39EE03            bsr.w   sub_FFF53473  ; XREF OUT: 0xFFF53473:sub_FFF53473
  FFF53088  383703            bra.w   sub_FFF533BF  ; XREF OUT: 0xFFF533BF:sub_FFF533BF
