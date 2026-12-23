; ============================================================================
; Function: sub_FFF04637
; Address:  0xFFF04637 - 0xFFF046B2 (size=123 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
; ============================================================================

sub_FFF04637:
  ; XREF IN: 0xFFF7D014(Data_Offset)
  FFF04637  6E68              pushm   r6-r8
  FFF04639  FB82102C0000      mov.l   #byte_2C10, r8  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0463F  EF16              mov.l   r1, r6
  FFF04641  5D8102            movu.w  4[r8], r1
  FFF04644  5B66              movu.b  r6, r6
  FFF04646  39B2F2            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF04649  EF17              mov.l   r1, r7
  FFF0464B  6106              cmp     #0, r6
  FFF0464D  2052              beq.b   loc_FFF0469F  ; XREF OUT: 0xFFF0469F:loc_FFF0469F
  FFF0464F  5D8502            movu.w  4[r8], r5
  FFF04652  FB6AEF03          mov.l   #3EFh, r6
  FFF04656  755513            cmp     #13h, r5
  FFF04659  1D                bne.s   loc_FFF0465E  ; XREF OUT: 0xFFF0465E:loc_FFF0465E
  FFF0465A  FB6AE303          mov.l   #3E3h, r6
loc_FFF0465E:
  ; XREF IN: 0xFFF04659(Code_Near_Jump)
  FFF0465E  05511003          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF04662  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF04668  BAD4              movu.w  14h[r5], r4
  FFF0466A  FF3546            mul     r4, r6, r5
  FFF0466D  FD7895E803        divu    #3E8h, r5
  FFF04672  4751              cmp     r5, r1
  FFF04674  2305              bltu.b  loc_FFF04679  ; XREF OUT: 0xFFF04679:loc_FFF04679
  FFF04676  6611              mov.l   #1, r1
  FFF04678  09                bra.s   loc_FFF04681  ; XREF OUT: 0xFFF04681:loc_FFF04681
loc_FFF04679:
  ; XREF IN: 0xFFF04674(Code_Near_Jump)
  FFF04679  5875              movu.b  [r7], r5
  FFF0467B  7555FF            cmp     #-1, r5
  FFF0467E  19                bne.s   loc_FFF04687  ; XREF OUT: 0xFFF04687:loc_FFF04687
  FFF0467F  6621              mov.l   #2, r1
loc_FFF04681:
  ; XREF IN: 0xFFF04678(Code_Near_Jump)
  FFF04681  397B01            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
  FFF04684  3F6803            rtsd    #0Ch, r6-r8
loc_FFF04687:
  ; XREF IN: 0xFFF0467E(Code_Near_Jump)
  FFF04687  6215              add     #1, r5
  FFF04689  C375              mov.b   r5, [r7]
  FFF0468B  F985050A          mov.w   #0Ah, 0Ah[r8]
  FFF0468F  395A01            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
  FFF04692  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04698  F056              bset    #6, [r5].b
  FFF0469A  F054              bset    #4, [r5].b
  FFF0469C  3F6803            rtsd    #0Ch, r6-r8
loc_FFF0469F:
  ; XREF IN: 0xFFF0464D(Code_Near_Jump)
  FFF0469F  F87400            mov.b   #0, [r7]
  FFF046A2  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF046A8  F056              bset    #6, [r5].b
  FFF046AA  F054              bset    #4, [r5].b
  FFF046AC  392801            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
  FFF046AF  3F6803            rtsd    #0Ch, r6-r8
