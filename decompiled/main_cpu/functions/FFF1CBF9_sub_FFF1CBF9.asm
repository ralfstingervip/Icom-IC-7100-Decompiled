; ============================================================================
; Function: sub_FFF1CBF9
; Address:  0xFFF1CBF9 - 0xFFF1CC1A (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CB46 (sub_FFF1CB43) [Code_Near_Call]
; ============================================================================

sub_FFF1CBF9:
  ; XREF IN: 0xFFF1CB46(Code_Near_Call)
  FFF1CBF9  FB12F0B10000      mov.l   #byte_B1F0, r1  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1CBFF  FB3AB803          mov.l   #3B8h, r3
  FFF1CC03  6602              mov.l   #0, r2
  FFF1CC05  7F88              sstr.b
  FFF1CC07  FB22AFB0F9FF      mov.l   #unk_FFF9B0AF, r2  ; XREF OUT: 0xFFF9B0AF:unk_FFF9B0AF
  FFF1CC0D  FB12F0B10000      mov.l   #byte_B1F0, r1  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1CC13  FB3AB803          mov.l   #3B8h, r3
  FFF1CC17  7F8F              smovf
  FFF1CC19  02                rts
