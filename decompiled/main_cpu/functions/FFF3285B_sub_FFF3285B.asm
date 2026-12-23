; ============================================================================
; Function: sub_FFF3285B
; Address:  0xFFF3285B - 0xFFF328B1 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F618 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF3285B:
  ; XREF IN: 0xFFF2F618(Code_Near_Call)
  FFF3285B  7EA6              push.l  r6
  FFF3285D  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF32863  FB6217B20000      mov.l   #byte_B217, r6  ; XREF OUT: 0x0000B217:byte_B217
  FFF32869  5C52              movu.w  [r5], r2
  FFF3286B  EF61              mov.l   r6, r1
  FFF3286D  394ABE            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF32870  FB42DAC20000      mov.l   #byte_C2DA, r4  ; XREF OUT: 0x0000C2DA:byte_C2DA
  FFF32876  F440              btst    #0, [r4].b
  FFF32878  FCFD6202          bmgeu   #7, 2[r6].b
  FFF3287C  F54001            btst    #0, 1[r4].b
  FFF3287F  FCF96202          bmgeu   #6, 2[r6].b
  FFF32883  F54002            btst    #0, 2[r4].b
  FFF32886  FCF56202          bmgeu   #5, 2[r6].b
  FFF3288A  F54003            btst    #0, 3[r4].b
  FFF3288D  FCF16202          bmgeu   #4, 2[r6].b
  FFF32891  F54004            btst    #0, 4[r4].b
  FFF32894  FCED6202          bmgeu   #3, 2[r6].b
  FFF32898  F54006            btst    #0, 6[r4].b
  FFF3289B  FCE96202          bmgeu   #2, 2[r6].b
  FFF3289F  F54005            btst    #0, 5[r4].b
  FFF328A2  FCE56202          bmgeu   #1, 2[r6].b
  FFF328A6  716203            add     #3, r6, r2
  FFF328A9  6601              mov.l   #0, r1
  FFF328AB  7EB6              pop     r6
  FFF328AD  047227FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
