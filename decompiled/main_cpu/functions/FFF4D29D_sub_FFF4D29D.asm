; ============================================================================
; Function: sub_FFF4D29D
; Address:  0xFFF4D29D - 0xFFF4D2A1 (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4C817 (sub_FFF4C817) [Code_Near_Call]
;   <- 0xFFF4CCCD (sub_FFF4CCC5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF577E2 (sub_FFF577E2) [Code_Near_Jump]
; ============================================================================

sub_FFF4D29D:
  ; XREF IN: 0xFFF4C817(Code_Near_Call), 0xFFF4CCCD(Code_Near_Call)
  FFF4D29D  0445A500          bra.a   sub_FFF577E2  ; XREF OUT: 0xFFF577E2:sub_FFF577E2
