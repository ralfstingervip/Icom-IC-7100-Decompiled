; ============================================================================
; Function: sub_FFF6FECE
; Address:  0xFFF6FECE - 0xFFF6FF11 (size=67 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF636CE (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6F7CB (sub_FFF6F6F8) [Code_Near_Call]
; ============================================================================

sub_FFF6FECE:
  ; XREF IN: 0xFFF636CE(Code_Near_Call), 0xFFF6F7CB(Code_Near_Call)
  FFF6FECE  FB22C83D0007      mov.l   #7003DC8h, r2
  FFF6FED4  FB12A02A0000      mov.l   #byte_2AA0, r1  ; XREF OUT: 0x00002AA0:byte_2AA0
  FFF6FEDA  6683              mov.l   #8, r3
  FFF6FEDC  7F8F              smovf
  FFF6FEDE  FB12A82A0000      mov.l   #byte_2AA8, r1  ; XREF OUT: 0x00002AA8:byte_2AA8
  FFF6FEE4  FB22D03D0007      mov.l   #7003DD0h, r2
  FFF6FEEA  754340            mov.l   #40h, r3 ; '@'
  FFF6FEED  7F8F              smovf
  FFF6FEEF  FB22103E0007      mov.l   #7003E10h, r2
  FFF6FEF5  FB12E82A0000      mov.l   #byte_2AE8, r1  ; XREF OUT: 0x00002AE8:byte_2AE8
  FFF6FEFB  6683              mov.l   #8, r3
  FFF6FEFD  7F8F              smovf
  FFF6FEFF  FB12F02A0000      mov.l   #byte_2AF0, r1  ; XREF OUT: 0x00002AF0:byte_2AF0
  FFF6FF05  FB22183E0007      mov.l   #7003E18h, r2
  FFF6FF0B  754340            mov.l   #40h, r3 ; '@'
  FFF6FF0E  7F8F              smovf
  FFF6FF10  02                rts
