; ============================================================================
; Function: sub_FFF34C79
; Address:  0xFFF34C79 - 0xFFF34CA3 (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34CAE (sub_FFF34CA3) [Code_Near_Call]
;   <- 0xFFF34D13 (sub_FFF34D00) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF43A88 (sub_FFF43A88) [Code_Near_Call]
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF12663 (sub_FFF12663) [Code_Near_Call]
; ============================================================================

sub_FFF34C79:
  ; XREF IN: 0xFFF34CAE(Code_Near_Call), 0xFFF34D13(Code_Near_Call)
  FFF34C79  7EA6              push.l  r6
  FFF34C7B  050DEE00          bsr.a   sub_FFF43A88  ; XREF OUT: 0xFFF43A88:sub_FFF43A88
  FFF34C7F  EF16              mov.l   r1, r6
  FFF34C81  05D5ED00          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF34C85  6181              cmp     #8, r1
  FFF34C87  1C                bne.s   loc_FFF34C8B  ; XREF OUT: 0xFFF34C8B:loc_FFF34C8B
  FFF34C88  6246              add     #4, r6
  FFF34C8A  0A                bra.s   loc_FFF34C94  ; XREF OUT: 0xFFF34C94:loc_FFF34C94
loc_FFF34C8B:
  ; XREF IN: 0xFFF34C87(Code_Near_Jump)
  FFF34C8B  05D8D9FD          bsr.a   sub_FFF12663  ; XREF OUT: 0xFFF12663:sub_FFF12663
  FFF34C8F  6101              cmp     #0, r1
  FFF34C91  13                beq.s   loc_FFF34C94  ; XREF OUT: 0xFFF34C94:loc_FFF34C94
  FFF34C92  6636              mov.l   #3, r6
loc_FFF34C94:
  ; XREF IN: 0xFFF34C8A(Code_Near_Jump), 0xFFF34C91(Code_Near_Jump)
  FFF34C94  5B65              movu.b  r6, r5
  FFF34C96  FB12CECBF8FF      mov.l   #unk_FFF8CBCE, r1  ; XREF OUT: 0xFFF8CBCE:unk_FFF8CBCE
  FFF34C9C  63A5              mul     #0Ah, r5
  FFF34C9E  4B51              add     r5, r1
  FFF34CA0  3F6601            rtsd    #4, r6-r6
