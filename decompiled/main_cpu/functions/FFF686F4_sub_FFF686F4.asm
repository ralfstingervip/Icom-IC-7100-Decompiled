; ============================================================================
; Function: sub_FFF686F4
; Address:  0xFFF686F4 - 0xFFF686FE (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DB9 (sub_FFF64D38) [Code_Near_Call]
; ============================================================================

sub_FFF686F4:
  ; XREF IN: 0xFFF64DB9(Code_Near_Call)
  FFF686F4  FB42441C0100      mov.l   #byte_11C44, r4  ; XREF OUT: 0x00011C44:byte_11C44
  FFF686FA  F84500            mov.w   #0, [r4]
  FFF686FD  02                rts
