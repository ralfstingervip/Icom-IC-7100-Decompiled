; ============================================================================
; Function: sub_FFF39AFE
; Address:  0xFFF39AFE - 0xFFF39B07 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EBA2 (sub_FFF0EB84) [Code_Near_Call]
; ============================================================================

sub_FFF39AFE:
  ; XREF IN: 0xFFF0EBA2(Code_Near_Call)
  FFF39AFE  FB529A360000      mov.l   #byte_369A, r5  ; XREF OUT: 0x0000369A:byte_369A
  FFF39B04  D351              mov.w   r1, [r5]
  FFF39B06  02                rts
