; ============================================================================
; Function: sub_FFF65FB6
; Address:  0xFFF65FB6 - 0xFFF65FC9 (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF66F3E (sub_FFF66E20) [Code_Near_Call]
;   <- 0xFFF6BF0C (sub_FFF6BEEC) [Code_Near_Jump]
; ============================================================================

sub_FFF65FB6:
  ; XREF IN: 0xFFF66F3E(Code_Near_Call), 0xFFF6BF0C(Code_Near_Jump)
  FFF65FB6  6605              mov.l   #0, r5
  FFF65FB8  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF65FBE  C345              mov.b   r5, [r4]
  FFF65FC0  FB42F01A0100      mov.l   #byte_11AF0, r4  ; XREF OUT: 0x00011AF0:byte_11AF0
  FFF65FC6  C345              mov.b   r5, [r4]
  FFF65FC8  02                rts
