; ============================================================================
; Function: sub_FFF4D15F
; Address:  0xFFF4D15F - 0xFFF4D16E (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C6F3 (sub_FFF4C6B3) [Code_Near_Call]
; ============================================================================

sub_FFF4D15F:
  ; XREF IN: 0xFFF4C6F3(Code_Near_Call)
  FFF4D15F  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
  FFF4D165  59458C            movu.b  8Ch[r4], r5
  FFF4D168  6105              cmp     #0, r5
  FFF4D16A  FCDB10            sceq.l  r1
  FFF4D16D  02                rts
