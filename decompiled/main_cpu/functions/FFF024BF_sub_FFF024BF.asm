; ============================================================================
; Function: sub_FFF024BF
; Address:  0xFFF024BF - 0xFFF024C4 (size=5 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF05BB7 (sub_FFF05B8D) [Code_Near_Jump]
;   <- 0xFFF13874 (sub_FFF13837) [Code_Near_Call]
; ============================================================================

sub_FFF024BF:
  ; XREF IN: 0xFFF024C1(Code_Near_Jump), 0xFFF05BB7(Code_Near_Jump), 0xFFF13874(Code_Near_Call)
  FFF024BF  6011              sub     #1, r1
  FFF024C1  21FE              bne.b   sub_FFF024BF  ; XREF OUT: 0xFFF024BF:sub_FFF024BF
  FFF024C3  02                rts
