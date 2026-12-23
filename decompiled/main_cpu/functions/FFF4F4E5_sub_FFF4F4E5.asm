; ============================================================================
; Function: sub_FFF4F4E5
; Address:  0xFFF4F4E5 - 0xFFF4F527 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A352 (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4F4E5:
  ; XREF IN: 0xFFF4A352(Code_Near_Call)
  FFF4F4E5  7EA6              push.l  r6
  FFF4F4E7  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4F4ED  5B22              movu.b  r2, r2
  FFF4F4EF  EF16              mov.l   r1, r6
  FFF4F4F1  6601              mov.l   #0, r1
  FFF4F4F3  5945F5            movu.b  0F5h[r4], r5
  FFF4F4F6  6102              cmp     #0, r2
  FFF4F4F8  212C              bne.b   loc_FFF4F524  ; XREF OUT: 0xFFF4F524:loc_FFF4F524
  FFF4F4FA  6115              cmp     #1, r5
  FFF4F4FC  2113              bne.b   loc_FFF4F50F  ; XREF OUT: 0xFFF4F50F:loc_FFF4F50F
  FFF4F4FE  FB22020C0000      mov.l   #byte_C02, r2  ; XREF OUT: 0x00000C02:byte_C02
  FFF4F504  6663              mov.l   #6, r3
  FFF4F506  EF61              mov.l   r6, r1
  FFF4F508  7F8F              smovf
  FFF4F50A  3C667A            mov.b   #7Ah, 6[r6] ; 'z'
  FFF4F50D  2E15              bra.b   loc_FFF4F522  ; XREF OUT: 0xFFF4F522:loc_FFF4F522
loc_FFF4F50F:
  ; XREF IN: 0xFFF4F4FC(Code_Near_Jump)
  FFF4F50F  6125              cmp     #2, r5
  FFF4F511  2113              bne.b   loc_FFF4F524  ; XREF OUT: 0xFFF4F524:loc_FFF4F524
  FFF4F513  FB22FC0B0000      mov.l   #byte_BFC, r2  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF4F519  6663              mov.l   #6, r3
  FFF4F51B  EF61              mov.l   r6, r1
  FFF4F51D  7F8F              smovf
  FFF4F51F  3C6668            mov.b   #68h, 6[r6] ; 'h'
loc_FFF4F522:
  ; XREF IN: 0xFFF4F50D(Code_Near_Jump)
  FFF4F522  6671              mov.l   #7, r1
loc_FFF4F524:
  ; XREF IN: 0xFFF4F4F8(Code_Near_Jump), 0xFFF4F511(Code_Near_Jump)
  FFF4F524  3F6601            rtsd    #4, r6-r6
