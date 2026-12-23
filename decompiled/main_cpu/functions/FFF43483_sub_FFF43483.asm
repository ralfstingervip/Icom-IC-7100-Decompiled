; ============================================================================
; Function: sub_FFF43483
; Address:  0xFFF43483 - 0xFFF434A4 (size=33 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF10D4C (sub_FFF10D4C) [Code_Near_Call]
;   -> 0xFFF10D33 (sub_FFF10D33) [Code_Near_Call]
; ============================================================================

sub_FFF43483:
  ; XREF IN: 0xFFF084DF(Data_Offset)
  FFF43483  7EA6              push.l  r6
  FFF43485  5B11              movu.b  r1, r1
  FFF43487  6841              shlr    #4, r1
  FFF43489  5B16              movu.b  r1, r6
  FFF4348B  05C1D8FC          bsr.a   sub_FFF10D4C  ; XREF OUT: 0xFFF10D4C:sub_FFF10D4C
  FFF4348F  4716              cmp     r1, r6
  FFF43491  2010              beq.b   loc_FFF434A1  ; XREF OUT: 0xFFF434A1:loc_FFF434A1
  FFF43493  EF61              mov.l   r6, r1
  FFF43495  059ED8FC          bsr.a   sub_FFF10D33  ; XREF OUT: 0xFFF10D33:sub_FFF10D33
  FFF43499  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4349F  F056              bset    #6, [r5].b
loc_FFF434A1:
  ; XREF IN: 0xFFF43491(Code_Near_Jump)
  FFF434A1  3F6601            rtsd    #4, r6-r6
