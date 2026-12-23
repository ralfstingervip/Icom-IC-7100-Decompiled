; ============================================================================
; Function: sub_FFF34B8E
; Address:  0xFFF34B8E - 0xFFF34B9F (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34BF7 (sub_FFF34BE3) [Code_Near_Call]
; ============================================================================

sub_FFF34B8E:
  ; XREF IN: 0xFFF34BF7(Code_Near_Call)
  FFF34B8E  FB424C340000      mov.l   #byte_344C, r4  ; XREF OUT: 0x0000344C:byte_344C
  FFF34B94  5C45              movu.w  [r4], r5
  FFF34B96  FB423C340000      mov.l   #byte_343C, r4  ; XREF OUT: 0x0000343C:byte_343C
  FFF34B9C  91CD              mov.w   r5, 0Eh[r4]
  FFF34B9E  02                rts
