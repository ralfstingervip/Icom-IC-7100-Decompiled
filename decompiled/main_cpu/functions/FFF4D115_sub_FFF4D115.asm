; ============================================================================
; Function: sub_FFF4D115
; Address:  0xFFF4D115 - 0xFFF4D119 (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF51B4E (sub_FFF51B28) [Code_Near_Call]
;   <- 0xFFF522F6 (sub_FFF522DE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Jump]
; ============================================================================

sub_FFF4D115:
  ; XREF IN: 0xFFF51B4E(Code_Near_Call), 0xFFF522F6(Code_Near_Call)
  FFF4D115  04ECA000          bra.a   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
