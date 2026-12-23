; ============================================================================
; Function: sub_FFF4DEC0
; Address:  0xFFF4DEC0 - 0xFFF4DF0E (size=78 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EE63 (sub_FFF4EE0F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
; ============================================================================

sub_FFF4DEC0:
  ; XREF IN: 0xFFF4EE63(Code_Near_Call)
  FFF4DEC0  7EA6              push.l  r6
  FFF4DEC2  05746F00          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF4DEC6  FB4255C30000      mov.l   #byte_C355, r4  ; XREF OUT: 0x0000C355:byte_C355
  FFF4DECC  5845              movu.b  [r4], r5
  FFF4DECE  6606              mov.l   #0, r6
  FFF4DED0  6105              cmp     #0, r5
  FFF4DED2  14                beq.s   loc_FFF4DED6  ; XREF OUT: 0xFFF4DED6:loc_FFF4DED6
  FFF4DED3  754610            mov.l   #10h, r6
loc_FFF4DED6:
  ; XREF IN: 0xFFF4DED2(Code_Near_Jump)
  FFF4DED6  B04D              movu.b  1[r4], r5
  FFF4DED8  6105              cmp     #0, r5
  FFF4DEDA  13                beq.s   loc_FFF4DEDD  ; XREF OUT: 0xFFF4DEDD:loc_FFF4DEDD
  FFF4DEDB  7836              bset    #3, r6
loc_FFF4DEDD:
  ; XREF IN: 0xFFF4DEDA(Code_Near_Jump)
  FFF4DEDD  B0C5              movu.b  2[r4], r5
  FFF4DEDF  6105              cmp     #0, r5
  FFF4DEE1  13                beq.s   loc_FFF4DEE4  ; XREF OUT: 0xFFF4DEE4:loc_FFF4DEE4
  FFF4DEE2  7826              bset    #2, r6
loc_FFF4DEE4:
  ; XREF IN: 0xFFF4DEE1(Code_Near_Jump)
  FFF4DEE4  B0CD              movu.b  3[r4], r5
  FFF4DEE6  6105              cmp     #0, r5
  FFF4DEE8  16                beq.s   loc_FFF4DEEE  ; XREF OUT: 0xFFF4DEEE:loc_FFF4DEEE
  FFF4DEE9  6101              cmp     #0, r1
  FFF4DEEB  1B                bne.s   loc_FFF4DEEE  ; XREF OUT: 0xFFF4DEEE:loc_FFF4DEEE
  FFF4DEEC  7816              bset    #1, r6
loc_FFF4DEEE:
  ; XREF IN: 0xFFF4DEE8(Code_Near_Jump), 0xFFF4DEEB(Code_Near_Jump)
  FFF4DEEE  B145              movu.b  4[r4], r5
  FFF4DEF0  6105              cmp     #0, r5
  FFF4DEF2  16                beq.s   loc_FFF4DEF8  ; XREF OUT: 0xFFF4DEF8:loc_FFF4DEF8
  FFF4DEF3  6101              cmp     #0, r1
  FFF4DEF5  1B                bne.s   loc_FFF4DEF8  ; XREF OUT: 0xFFF4DEF8:loc_FFF4DEF8
  FFF4DEF6  7806              bset    #0, r6
loc_FFF4DEF8:
  ; XREF IN: 0xFFF4DEF2(Code_Near_Jump), 0xFFF4DEF5(Code_Near_Jump)
  FFF4DEF8  B14D              movu.b  5[r4], r5
  FFF4DEFA  6105              cmp     #0, r5
  FFF4DEFC  16                beq.s   loc_FFF4DF02  ; XREF OUT: 0xFFF4DF02:loc_FFF4DF02
  FFF4DEFD  6101              cmp     #0, r1
  FFF4DEFF  1B                bne.s   loc_FFF4DF02  ; XREF OUT: 0xFFF4DF02:loc_FFF4DF02
  FFF4DF00  7856              bset    #5, r6
loc_FFF4DF02:
  ; XREF IN: 0xFFF4DEFC(Code_Near_Jump), 0xFFF4DEFF(Code_Near_Jump)
  FFF4DF02  5B66              movu.b  r6, r6
  FFF4DF04  6106              cmp     #0, r6
  FFF4DF06  1B                bne.s   loc_FFF4DF09  ; XREF OUT: 0xFFF4DF09:loc_FFF4DF09
  FFF4DF07  6686              mov.l   #8, r6
loc_FFF4DF09:
  ; XREF IN: 0xFFF4DF06(Code_Near_Jump)
  FFF4DF09  EF61              mov.l   r6, r1
  FFF4DF0B  3F6601            rtsd    #4, r6-r6
