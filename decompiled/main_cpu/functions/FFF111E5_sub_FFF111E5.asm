; ============================================================================
; Function: sub_FFF111E5
; Address:  0xFFF111E5 - 0xFFF111E8 (size=3 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF10900 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF23AAD (sub_FFF23AAD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Jump]
; ============================================================================

sub_FFF111E5:
  ; XREF IN: 0xFFF10900(Code_Near_Call), 0xFFF23AAD(Code_Near_Call)
  FFF111E5  3869FE            bra.w   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
