; ============================================================================
; Function: sub_FFF36C71
; Address:  0xFFF36C71 - 0xFFF36CB5 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36C66 (sub_FFF36C36) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF19602 (sub_FFF19602) [Code_Near_Call]
;   -> 0xFFF34CA3 (sub_FFF34CA3) [Code_Near_Call]
; ============================================================================

sub_FFF36C71:
  ; XREF IN: 0xFFF36C66(Code_Near_Call)
  FFF36C71  FB521FD90000      mov.l   #byte_D91F, r5  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF36C77  F057              bset    #7, [r5].b
  FFF36C79  FB42A4070000      mov.l   #byte_7A4, r4  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36C7F  F84400            mov.b   #0, [r4]
  FFF36C82  66A1              mov.l   #0Ah, r1
  FFF36C84  057E29FE          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
  FFF36C88  FB4238AA0000      mov.l   #byte_AA38, r4  ; XREF OUT: 0x0000AA38:byte_AA38
  FFF36C8E  F84401            mov.b   #1, [r4]
  FFF36C91  0512E0FF          bsr.a   sub_FFF34CA3  ; XREF OUT: 0xFFF34CA3:sub_FFF34CA3
  FFF36C95  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF36C9B  5845              movu.b  [r4], r5
  FFF36C9D  6105              cmp     #0, r5
  FFF36C9F  200D              beq.b   loc_FFF36CAC  ; XREF OUT: 0xFFF36CAC:loc_FFF36CAC
  FFF36CA1  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF36CA7  F055              bset    #5, [r5].b
  FFF36CA9  F84400            mov.b   #0, [r4]
loc_FFF36CAC:
  ; XREF IN: 0xFFF36C9F(Code_Near_Jump)
  FFF36CAC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF36CB2  F056              bset    #6, [r5].b
  FFF36CB4  02                rts
