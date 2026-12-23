; ============================================================================
; Function: sub_FFF6DDD7
; Address:  0xFFF6DDD7 - 0xFFF6DDEA (size=19 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF6D178 (sub_FFF6D174) [Code_Near_Call]
;   <- 0xFFF6D398 (sub_FFF6D38E) [Code_Near_Call]
;   <- 0xFFF6D73D (sub_FFF6D6CF) [Code_Near_Call]
;   <- 0xFFF6E4E7 (sub_FFF6E4E3) [Code_Near_Call]
;   <- 0xFFF6E707 (sub_FFF6E6FD) [Code_Near_Call]
;   <- 0xFFF6EAAC (sub_FFF6EA3E) [Code_Near_Call]
;   <- 0xFFF6F597 (sub_FFF6F593) [Code_Near_Call]
;   <- 0xFFF6F7F9 (sub_FFF6F7EF) [Code_Near_Call]
;   <- 0xFFF6FCFC (sub_FFF6FC00) [Code_Near_Call]
; ============================================================================

sub_FFF6DDD7:
  ; XREF IN: 0xFFF6D178(Code_Near_Call), 0xFFF6D398(Code_Near_Call), 0xFFF6D73D(Code_Near_Call), 0xFFF6E4E7(Code_Near_Call), 0xFFF6E707(Code_Near_Call), 0xFFF6EAAC(Code_Near_Call), 0xFFF6F597(Code_Near_Call), 0xFFF6F7F9(Code_Near_Call), ... (+1)
  FFF6DDD7  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6DDDD  5845              movu.b  [r4], r5
  FFF6DDDF  6135              cmp     #3, r5
  FFF6DDE1  16                beq.s   loc_FFF6DDE7  ; XREF OUT: 0xFFF6DDE7:loc_FFF6DDE7
  FFF6DDE2  6601              mov.l   #0, r1
  FFF6DDE4  6145              cmp     #4, r5
  FFF6DDE6  1B                bne.s   loc_FFF6DDE9  ; XREF OUT: 0xFFF6DDE9:loc_FFF6DDE9
loc_FFF6DDE7:
  ; XREF IN: 0xFFF6DDE1(Code_Near_Jump)
  FFF6DDE7  6611              mov.l   #1, r1
loc_FFF6DDE9:
  ; XREF IN: 0xFFF6DDE6(Code_Near_Jump)
  FFF6DDE9  02                rts
