; ============================================================================
; Function: sub_FFF55D71
; Address:  0xFFF55D71 - 0xFFF55DAF (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF550E5 (sub_FFF550BC) [Code_Near_Call]
;   <- 0xFFF551F8 (sub_FFF55150) [Code_Near_Call]
; ============================================================================

sub_FFF55D71:
  ; XREF IN: 0xFFF550E5(Code_Near_Call), 0xFFF551F8(Code_Near_Call)
  FFF55D71  7EA6              push.l  r6
  FFF55D73  6633              mov.l   #3, r3
  FFF55D75  6602              mov.l   #0, r2
  FFF55D77  EF16              mov.l   r1, r6
  FFF55D79  7F88              sstr.b
  FFF55D7B  3C634E            mov.b   #4Eh, 3[r6] ; 'N'
  FFF55D7E  716104            add     #4, r6, r1
  FFF55D81  6633              mov.l   #3, r3
  FFF55D83  6602              mov.l   #0, r2
  FFF55D85  7F88              sstr.b
  FFF55D87  3C6745            mov.b   #45h, 7[r6] ; 'E'
  FFF55D8A  716108            add     #8, r6, r1
  FFF55D8D  6633              mov.l   #3, r3
  FFF55D8F  754299            mov.l   #-67h, r2
  FFF55D92  7F88              sstr.b
  FFF55D94  71610B            add     #0Bh, r6, r1
  FFF55D97  6633              mov.l   #3, r3
  FFF55D99  754299            mov.l   #-67h, r2
  FFF55D9C  7F88              sstr.b
  FFF55D9E  71610E            add     #0Eh, r6, r1
  FFF55DA1  754310            mov.l   #10h, r3
  FFF55DA4  754220            mov.l   #20h, r2 ; ' '
  FFF55DA7  7F88              sstr.b
  FFF55DA9  3CEE00            mov.b   #0, 1Eh[r6]
  FFF55DAC  3F6601            rtsd    #4, r6-r6
