; ============================================================================
; Function: sub_FFF4DD34
; Address:  0xFFF4DD34 - 0xFFF4DD55 (size=33 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4153D (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF41639 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF41799 (sub_FFF416F9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF464A7 (sub_FFF464A7) [Code_Near_Call]
;   -> 0xFFF464B5 (sub_FFF464B5) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
; ============================================================================

sub_FFF4DD34:
  ; XREF IN: 0xFFF4153D(Code_Near_Call), 0xFFF41639(Code_Near_Call), 0xFFF41799(Code_Near_Call)
  FFF4DD34  7EA6              push.l  r6
  FFF4DD36  057187FF          bsr.a   sub_FFF464A7  ; XREF OUT: 0xFFF464A7:sub_FFF464A7
  FFF4DD3A  6606              mov.l   #0, r6
  FFF4DD3C  6101              cmp     #0, r1
  FFF4DD3E  2110              bne.b   loc_FFF4DD4E  ; XREF OUT: 0xFFF4DD4E:loc_FFF4DD4E
  FFF4DD40  057587FF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF4DD44  6101              cmp     #0, r1
  FFF4DD46  18                bne.s   loc_FFF4DD4E  ; XREF OUT: 0xFFF4DD4E:loc_FFF4DD4E
  FFF4DD47  059768FF          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF4DD4B  6101              cmp     #0, r1
  FFF4DD4D  13                beq.s   loc_FFF4DD50  ; XREF OUT: 0xFFF4DD50:loc_FFF4DD50
loc_FFF4DD4E:
  ; XREF IN: 0xFFF4DD3E(Code_Near_Jump), 0xFFF4DD46(Code_Near_Jump)
  FFF4DD4E  6616              mov.l   #1, r6
loc_FFF4DD50:
  ; XREF IN: 0xFFF4DD4D(Code_Near_Jump)
  FFF4DD50  EF61              mov.l   r6, r1
  FFF4DD52  3F6601            rtsd    #4, r6-r6
