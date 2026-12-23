; ============================================================================
; Function: sub_FFF328D1
; Address:  0xFFF328D1 - 0xFFF32920 (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F61E (sub_FFF2F4CF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF328D1:
  ; XREF IN: 0xFFF2F61E(Code_Near_Call)
  FFF328D1  7EA6              push.l  r6
  FFF328D3  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF328D9  FB6217B20000      mov.l   #byte_B217, r6  ; XREF OUT: 0x0000B217:byte_B217
  FFF328DF  5C52              movu.w  [r5], r2
  FFF328E1  EF61              mov.l   r6, r1
  FFF328E3  39D4BD            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF328E6  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF328EC  F440              btst    #0, [r4].b
  FFF328EE  FCFD6202          bmgeu   #7, 2[r6].b
  FFF328F2  F54001            btst    #0, 1[r4].b
  FFF328F5  FCF96202          bmgeu   #6, 2[r6].b
  FFF328F9  F54002            btst    #0, 2[r4].b
  FFF328FC  FCF56202          bmgeu   #5, 2[r6].b
  FFF32900  F54004            btst    #0, 4[r4].b
  FFF32903  FCF16202          bmgeu   #4, 2[r6].b
  FFF32907  F54003            btst    #0, 3[r4].b
  FFF3290A  FCED6202          bmgeu   #3, 2[r6].b
  FFF3290E  F54005            btst    #0, 5[r4].b
  FFF32911  FCE96202          bmgeu   #2, 2[r6].b
  FFF32915  716203            add     #3, r6, r2
  FFF32918  6601              mov.l   #0, r1
  FFF3291A  7EB6              pop     r6
  FFF3291C  040327FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
