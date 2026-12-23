; ============================================================================
; Function: sub_FFF509BE
; Address:  0xFFF509BE - 0xFFF509CB (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B6CB (sub_FFF3B6A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF51CB3 (sub_FFF51CB3) [Code_Near_Jump]
; ============================================================================

sub_FFF509BE:
  ; XREF IN: 0xFFF3B6CB(Code_Near_Call)
  FFF509BE  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF509C4  C341              mov.b   r1, [r4]
  FFF509C6  5B21              movu.b  r2, r1
  FFF509C8  38EB12            bra.w   sub_FFF51CB3  ; XREF OUT: 0xFFF51CB3:sub_FFF51CB3
