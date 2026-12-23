; ============================================================================
; Function: sub_FFF34B6D
; Address:  0xFFF34B6D - 0xFFF34B8E (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43751 (sub_FFF43730) [Code_Near_Call]
; ============================================================================

sub_FFF34B6D:
  ; XREF IN: 0xFFF43751(Code_Near_Call)
  FFF34B6D  FB423C340000      mov.l   #byte_343C, r4  ; XREF OUT: 0x0000343C:byte_343C
  FFF34B73  B9CD              movu.w  0Eh[r4], r5
  FFF34B75  FB424C340000      mov.l   #byte_344C, r4  ; XREF OUT: 0x0000344C:byte_344C
  FFF34B7B  D345              mov.w   r5, [r4]
  FFF34B7D  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF34B83  5845              movu.b  [r4], r5
  FFF34B85  FB424E340000      mov.l   #byte_344E, r4  ; XREF OUT: 0x0000344E:byte_344E
  FFF34B8B  D345              mov.w   r5, [r4]
  FFF34B8D  02                rts
