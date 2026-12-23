; ============================================================================
; Function: sub_FFF6BE93
; Address:  0xFFF6BE93 - 0xFFF6BEAA (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1FD74 (sub_FFF1FD72) [Code_Near_Call]
;   <- 0xFFF1FDF3 (sub_FFF1FDF3) [Code_Near_Call]
;   <- 0xFFF33D52 (sub_FFF33C9F) [Code_Near_Call]
; ============================================================================

sub_FFF6BE93:
  ; XREF IN: 0xFFF1FD74(Code_Near_Call), 0xFFF1FDF3(Code_Near_Call), 0xFFF33D52(Code_Near_Call)
  FFF6BE93  FB4218210000      mov.l   #byte_2118, r4  ; XREF OUT: 0x00002118:byte_2118
  FFF6BE99  5845              movu.b  [r4], r5
  FFF6BE9B  6601              mov.l   #0, r1
  FFF6BE9D  6105              cmp     #0, r5
  FFF6BE9F  12                beq.s   loc_FFF6BEA9  ; XREF OUT: 0xFFF6BEA9:loc_FFF6BEA9
  FFF6BEA0  B04D              movu.b  1[r4], r5
  FFF6BEA2  6621              mov.l   #2, r1
  FFF6BEA4  6105              cmp     #0, r5
  FFF6BEA6  13                beq.s   loc_FFF6BEA9  ; XREF OUT: 0xFFF6BEA9:loc_FFF6BEA9
  FFF6BEA7  6611              mov.l   #1, r1
loc_FFF6BEA9:
  ; XREF IN: 0xFFF6BE9F(Code_Near_Jump), 0xFFF6BEA6(Code_Near_Jump)
  FFF6BEA9  02                rts
