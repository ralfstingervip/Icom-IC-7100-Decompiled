; ============================================================================
; Function: sub_FFF356EF
; Address:  0xFFF356EF - 0xFFF356F7 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35651 (sub_FFF35651) [Code_Near_Call]
; ============================================================================

sub_FFF356EF:
  ; XREF IN: 0xFFF35651(Code_Near_Call)
  FFF356EF  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF356F4  5C51              movu.w  [r5], r1
  FFF356F6  02                rts
