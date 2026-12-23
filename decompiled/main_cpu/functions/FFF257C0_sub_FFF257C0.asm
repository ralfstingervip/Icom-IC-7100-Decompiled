; ============================================================================
; Function: sub_FFF257C0
; Address:  0xFFF257C0 - 0xFFF257D5 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2582F (sub_FFF257F9) [Code_Near_Call]
; ============================================================================

sub_FFF257C0:
  ; XREF IN: 0xFFF2582F(Code_Near_Call)
  FFF257C0  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF257C6  5845              movu.b  [r4], r5
  FFF257C8  6601              mov.l   #0, r1
  FFF257CA  6115              cmp     #1, r5
  FFF257CC  18                bne.s   loc_FFF257D4  ; XREF OUT: 0xFFF257D4:loc_FFF257D4
  FFF257CD  B345              movu.b  0Ch[r4], r5
  FFF257CF  6105              cmp     #0, r5
  FFF257D1  13                beq.s   loc_FFF257D4  ; XREF OUT: 0xFFF257D4:loc_FFF257D4
  FFF257D2  6611              mov.l   #1, r1
loc_FFF257D4:
  ; XREF IN: 0xFFF257CC(Code_Near_Jump), 0xFFF257D1(Code_Near_Jump)
  FFF257D4  02                rts
