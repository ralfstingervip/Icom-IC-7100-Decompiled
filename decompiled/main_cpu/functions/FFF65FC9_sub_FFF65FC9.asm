; ============================================================================
; Function: sub_FFF65FC9
; Address:  0xFFF65FC9 - 0xFFF65FE5 (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF33D88 (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF6A8C0 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF65FC9:
  ; XREF IN: 0xFFF33D88(Code_Near_Call), 0xFFF6A8C0(Code_Near_Call)
  FFF65FC9  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF65FCF  5845              movu.b  [r4], r5
  FFF65FD1  6105              cmp     #0, r5
  FFF65FD3  210F              bne.b   loc_FFF65FE2  ; XREF OUT: 0xFFF65FE2:loc_FFF65FE2
  FFF65FD5  FB42F01A0100      mov.l   #byte_11AF0, r4  ; XREF OUT: 0x00011AF0:byte_11AF0
  FFF65FDB  5845              movu.b  [r4], r5
  FFF65FDD  6601              mov.l   #0, r1
  FFF65FDF  6105              cmp     #0, r5
  FFF65FE1  13                beq.s   loc_FFF65FE4  ; XREF OUT: 0xFFF65FE4:loc_FFF65FE4
loc_FFF65FE2:
  ; XREF IN: 0xFFF65FD3(Code_Near_Jump)
  FFF65FE2  6611              mov.l   #1, r1
loc_FFF65FE4:
  ; XREF IN: 0xFFF65FE1(Code_Near_Jump)
  FFF65FE4  02                rts
