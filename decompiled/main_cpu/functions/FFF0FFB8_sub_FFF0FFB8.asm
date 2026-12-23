; ============================================================================
; Function: sub_FFF0FFB8
; Address:  0xFFF0FFB8 - 0xFFF0FFC5 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F671 (sub_FFF0F487) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0FF68 (sub_FFF0FF68) [Code_Near_Jump]
; ============================================================================

sub_FFF0FFB8:
  ; XREF IN: 0xFFF0F671(Code_Near_Call)
  FFF0FFB8  FB1211C10000      mov.l   #byte_C111, r1  ; XREF OUT: 0x0000C111:byte_C111
  FFF0FFBE  7543FF            mov.l   #-1, r3
  FFF0FFC1  6602              mov.l   #0, r2
  FFF0FFC3  2EA5              bra.b   sub_FFF0FF68  ; XREF OUT: 0xFFF0FF68:sub_FFF0FF68
