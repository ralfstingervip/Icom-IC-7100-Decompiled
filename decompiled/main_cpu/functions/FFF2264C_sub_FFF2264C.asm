; ============================================================================
; Function: sub_FFF2264C
; Address:  0xFFF2264C - 0xFFF22661 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22646 (sub_FFF22640) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF2264C:
  ; XREF IN: 0xFFF22646(Code_Near_Call)
  FFF2264C  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22652  F1570B            bset    #7, 0Bh[r5].b
  FFF22655  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2265B  F054              bset    #4, [r5].b
  FFF2265D  0488CDFE          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
