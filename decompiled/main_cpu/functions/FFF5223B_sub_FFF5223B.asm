; ============================================================================
; Function: sub_FFF5223B
; Address:  0xFFF5223B - 0xFFF52253 (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF5223B:
  ; XREF IN: 0xFFF514F1(Data_Offset)
  FFF5223B  7EA6              push.l  r6
  FFF5223D  EF26              mov.l   r2, r6
  FFF5223F  EF12              mov.l   r1, r2
  FFF52241  FB128A0D0000      mov.l   #byte_D8A, r1  ; XREF OUT: 0x00000D8A:byte_D8A
  FFF52247  6683              mov.l   #8, r3
  FFF52249  7F8F              smovf
  FFF5224B  F86404            mov.b   #4, [r6]
  FFF5224E  6611              mov.l   #1, r1
  FFF52250  3F6601            rtsd    #4, r6-r6
