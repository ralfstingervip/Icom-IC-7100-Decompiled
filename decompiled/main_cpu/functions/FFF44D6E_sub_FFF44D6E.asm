; ============================================================================
; Function: sub_FFF44D6E
; Address:  0xFFF44D6E - 0xFFF44D88 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B82E (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF44D6E:
  ; XREF IN: 0xFFF1B82E(Code_Near_Call)
  FFF44D6E  FB5264DC0000      mov.l   #byte_DC64, r5  ; XREF OUT: 0x0000DC64:byte_DC64
  FFF44D74  C351              mov.b   r1, [r5]
  FFF44D76  FB425FDC0000      mov.l   #byte_DC5F, r4  ; XREF OUT: 0x0000DC5F:byte_DC5F
  FFF44D7C  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44D82  F84400            mov.b   #0, [r4]
  FFF44D85  F057              bset    #7, [r5].b
  FFF44D87  02                rts
