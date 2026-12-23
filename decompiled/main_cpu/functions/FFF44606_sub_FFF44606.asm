; ============================================================================
; Function: sub_FFF44606
; Address:  0xFFF44606 - 0xFFF44611 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11CA7 (sub_FFF11C5D) [Code_Near_Call]
; ============================================================================

sub_FFF44606:
  ; XREF IN: 0xFFF11CA7(Code_Near_Call)
  FFF44606  FB229EDB0000      mov.l   #byte_DB9E, r2  ; XREF OUT: 0x0000DB9E:byte_DB9E
  FFF4460C  6683              mov.l   #8, r3
  FFF4460E  7F8F              smovf
  FFF44610  02                rts
