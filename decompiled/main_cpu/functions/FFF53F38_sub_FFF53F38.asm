; ============================================================================
; Function: sub_FFF53F38
; Address:  0xFFF53F38 - 0xFFF53F50 (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF53F38:
  ; XREF IN: 0xFFF53F00(Data_Offset)
  FFF53F38  7EA6              push.l  r6
  FFF53F3A  EF26              mov.l   r2, r6
  FFF53F3C  EF12              mov.l   r1, r2
  FFF53F3E  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53F44  6683              mov.l   #8, r3
  FFF53F46  7F8F              smovf
  FFF53F48  F86404            mov.b   #4, [r6]
  FFF53F4B  6611              mov.l   #1, r1
  FFF53F4D  3F6601            rtsd    #4, r6-r6
