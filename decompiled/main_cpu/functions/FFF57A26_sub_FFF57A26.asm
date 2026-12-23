; ============================================================================
; Function: sub_FFF57A26
; Address:  0xFFF57A26 - 0xFFF57A31 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF591C4 (sub_FFF59139) [Code_Near_Call]
;   <- 0xFFF59A5A (sub_FFF599DD) [Code_Near_Call]
; ============================================================================

sub_FFF57A26:
  ; XREF IN: 0xFFF591C4(Code_Near_Call), 0xFFF59A5A(Code_Near_Call)
  FFF57A26  FB5238430000      mov.l   #byte_4338, r5  ; XREF OUT: 0x00004338:byte_4338
  FFF57A2C  D351              mov.w   r1, [r5]
  FFF57A2E  905A              mov.w   r2, 2[r5]
  FFF57A30  02                rts
