; ============================================================================
; Function: sub_FFF44E23
; Address:  0xFFF44E23 - 0xFFF44E36 (size=19 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4DDC2 (sub_FFF4DD8B) [Code_Near_Call]
;   <- 0xFFF4E6AB (sub_FFF4E683) [Code_Near_Jump]
;   <- 0xFFF4EDFE (sub_FFF4EDE1) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF45FF2 (sub_FFF45FF2) [Code_Near_Jump]
; ============================================================================

sub_FFF44E23:
  ; XREF IN: 0xFFF4DDC2(Code_Near_Call), 0xFFF4E6AB(Code_Near_Jump), 0xFFF4EDFE(Code_Near_Jump)
  FFF44E23  FB5265DC0000      mov.l   #byte_DC65, r5  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44E29  F052              bset    #2, [r5].b
  FFF44E2B  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44E31  F056              bset    #6, [r5].b
  FFF44E33  38BF11            bra.w   sub_FFF45FF2  ; XREF OUT: 0xFFF45FF2:sub_FFF45FF2
