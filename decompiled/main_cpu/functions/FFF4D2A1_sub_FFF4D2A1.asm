; ============================================================================
; Function: sub_FFF4D2A1
; Address:  0xFFF4D2A1 - 0xFFF4D2A5 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4C837 (sub_FFF4C837) [Code_Near_Call]
;   <- 0xFFF4CD04 (sub_FFF4CD00) [Code_Near_Call]
;   <- 0xFFF4CECF (sub_FFF4CEA3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF577EE (sub_FFF577EE) [Code_Near_Jump]
; ============================================================================

sub_FFF4D2A1:
  ; XREF IN: 0xFFF4C837(Code_Near_Call), 0xFFF4CD04(Code_Near_Call), 0xFFF4CECF(Code_Near_Call)
  FFF4D2A1  044DA500          bra.a   sub_FFF577EE  ; XREF OUT: 0xFFF577EE:sub_FFF577EE
