; ============================================================================
; Function: sub_FFF53198
; Address:  0xFFF53198 - 0xFFF531A1 (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF34427 (sub_FFF34425) [Code_Near_Call]
;   <- 0xFFF344BF (sub_FFF344AC) [Code_Near_Call]
;   <- 0xFFF530A1 (sub_FFF37B54) [Code_Near_Call]
;   <- 0xFFF53106 (sub_FFF53106) [Code_Near_Call]
; ============================================================================

sub_FFF53198:
  ; XREF IN: 0xFFF34427(Code_Near_Call), 0xFFF344BF(Code_Near_Call), 0xFFF530A1(Code_Near_Call), 0xFFF53106(Code_Near_Call)
  FFF53198  FB4262EB0000      mov.l   #byte_EB62, r4  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5319E  5841              movu.b  [r4], r1
  FFF531A0  02                rts
