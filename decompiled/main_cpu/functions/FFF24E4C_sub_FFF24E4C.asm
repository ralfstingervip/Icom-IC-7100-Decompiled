; ============================================================================
; Function: sub_FFF24E4C
; Address:  0xFFF24E4C - 0xFFF24E5B (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24C08 (sub_FFF24B9F) [Code_Near_Call]
; ============================================================================

sub_FFF24E4C:
  ; XREF IN: 0xFFF24C08(Code_Near_Call)
  FFF24E4C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24E52  B94D              movu.w  0Ah[r4], r5
  FFF24E54  755524            cmp     #24h, r5 ; '$'
  FFF24E57  FCDB10            sceq.l  r1
  FFF24E5A  02                rts
