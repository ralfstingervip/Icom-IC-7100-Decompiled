; ============================================================================
; Function: sub_FFF17878
; Address:  0xFFF17878 - 0xFFF17882 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD2F (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF17878:
  ; XREF IN: 0xFFF1BD2F(Code_Near_Call)
  FFF17878  FB42B4A80000      mov.l   #byte_A8B4, r4  ; XREF OUT: 0x0000A8B4:byte_A8B4
  FFF1787E  F84400            mov.b   #0, [r4]
  FFF17881  02                rts
