; ============================================================================
; Function: sub_FFF53F1F
; Address:  0xFFF53F1F - 0xFFF53F38 (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF53F1F:
  ; XREF IN: 0xFFF53EE0(Data_Offset)
  FFF53F1F  7EA6              push.l  r6
  FFF53F21  EF26              mov.l   r2, r6
  FFF53F23  EF12              mov.l   r1, r2
  FFF53F25  FB12CEF10000      mov.l   #byte_F1CE, r1  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53F2B  754310            mov.l   #10h, r3
  FFF53F2E  7F8F              smovf
  FFF53F30  F86404            mov.b   #4, [r6]
  FFF53F33  6611              mov.l   #1, r1
  FFF53F35  3F6601            rtsd    #4, r6-r6
