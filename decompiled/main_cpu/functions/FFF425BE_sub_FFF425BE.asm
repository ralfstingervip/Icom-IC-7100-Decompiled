; ============================================================================
; Function: sub_FFF425BE
; Address:  0xFFF425BE - 0xFFF425CF (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB72 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF425BE:
  ; XREF IN: 0xFFF1BB72(Code_Near_Call)
  FFF425BE  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF425C4  F05F              bclr    #7, [r5].b
  FFF425C6  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF425CC  F05F              bclr    #7, [r5].b
  FFF425CE  02                rts
