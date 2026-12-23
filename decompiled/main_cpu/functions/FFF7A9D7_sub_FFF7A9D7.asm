; ============================================================================
; Function: sub_FFF7A9D7
; Address:  0xFFF7A9D7 - 0xFFF7A9EE (size=23 bytes, chunks=1)
; ============================================================================

sub_FFF7A9D7:
  FFF7A9D7  FB4E805101        mov.l   #byte_15180, r4  ; XREF OUT: 0x00015180:byte_15180
  FFF7A9DC  EF15              mov.l   r1, r5
  FFF7A9DE  FC2345            div     r4, r5
  FFF7A9E1  4F45              mul     r4, r5
  FFF7A9E3  4351              sub     r5, r1
  FFF7A9E5  FB52082C0000      mov.l   #byte_2C08, r5  ; XREF OUT: 0x00002C08:byte_2C08
  FFF7A9EB  E351              mov.l   r1, [r5]
  FFF7A9ED  02                rts
