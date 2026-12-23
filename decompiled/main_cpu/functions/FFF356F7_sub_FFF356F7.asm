; ============================================================================
; Function: sub_FFF356F7
; Address:  0xFFF356F7 - 0xFFF356FF (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35666 (sub_FFF35666) [Code_Near_Call]
; ============================================================================

sub_FFF356F7:
  ; XREF IN: 0xFFF35666(Code_Near_Call)
  FFF356F7  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF356FC  B859              movu.w  2[r5], r1
  FFF356FE  02                rts
