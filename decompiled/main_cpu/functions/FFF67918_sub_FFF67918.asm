; ============================================================================
; Function: sub_FFF67918
; Address:  0xFFF67918 - 0xFFF67A06 (size=238 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67B1C (sub_FFF67AF3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF13E5E (sub_FFF13E5E) [Code_Near_Call]
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF13E6E (sub_FFF13E6E) [Code_Near_Call]
;   -> 0xFFF13E78 (sub_FFF13E78) [Code_Near_Call]
; ============================================================================

sub_FFF67918:
  ; XREF IN: 0xFFF67B1C(Code_Near_Call)
  FFF67918  7EA6              push.l  r6
  FFF6791A  FBF2B81A0000      mov.l   #byte_1AB8, r15  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67920  58F4              movu.b  [r15], r4
  FFF67922  6114              cmp     #1, r4
  FFF67924  2129              bne.b   loc_FFF6794D  ; XREF OUT: 0xFFF6794D:loc_FFF6794D
  FFF67926  6604              mov.l   #0, r4
  FFF67928  FB32B6CB0107      mov.l   #701CBB6h, r3
  FFF6792E  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67934  E334              mov.l   r4, [r3]
  FFF67936  FB32181C0100      mov.l   #byte_11C18, r3  ; XREF OUT: 0x00011C18:byte_11C18
  FFF6793C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF67942  C3F4              mov.b   r4, [r15]
  FFF67944  D51F0B01          mov.w   16h[r1], 2[r15]
  FFF67948  F83401            mov.b   #1, [r3]
  FFF6794B  F056              bset    #6, [r5].b
loc_FFF6794D:
  ; XREF IN: 0xFFF67924(Code_Near_Jump)
  FFF6794D  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF67953  F456              btst    #6, [r5].b
  FFF67955  3BAE00            bne.w   loc_FFF67A03  ; XREF OUT: 0xFFF67A03:loc_FFF67A03
  FFF67958  FB62E11B0100      mov.l   #byte_11BE1, r6  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF6795E  5863              movu.b  [r6], r3
  FFF67960  6103              cmp     #0, r3
  FFF67962  3BA100            bne.w   loc_FFF67A03  ; XREF OUT: 0xFFF67A03:loc_FFF67A03
  FFF67965  6104              cmp     #0, r4
  FFF67967  3B9C00            bne.w   loc_FFF67A03  ; XREF OUT: 0xFFF67A03:loc_FFF67A03
  FFF6796A  05F4C4FA          bsr.a   sub_FFF13E5E  ; XREF OUT: 0xFFF13E5E:sub_FFF13E5E
  FFF6796E  6101              cmp     #0, r1
  FFF67970  3B9300            bne.w   loc_FFF67A03  ; XREF OUT: 0xFFF67A03:loc_FFF67A03
  FFF67973  FB32181C0100      mov.l   #byte_11C18, r3  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67979  5834              movu.b  [r3], r4
  FFF6797B  6104              cmp     #0, r4
  FFF6797D  3B8600            bne.w   loc_FFF67A03  ; XREF OUT: 0xFFF67A03:loc_FFF67A03
  FFF67980  056FCCFF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF67984  6101              cmp     #0, r1
  FFF67986  2A7D              bgt.b   loc_FFF67A03  ; XREF OUT: 0xFFF67A03:loc_FFF67A03
  FFF67988  FB52941B0000      mov.l   #byte_1B94, r5  ; XREF OUT: 0x00001B94:byte_1B94
  FFF6798E  FBF2B81A0000      mov.l   #byte_1AB8, r15  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67994  6604              mov.l   #0, r4
  FFF67996  E5FF0704          mov.l   1Ch[r15], 10h[r15]
  FFF6799A  E7F407            mov.l   r4, 1Ch[r15]
  FFF6799D  A15C              mov.l   r4, 14h[r5]
  FFF6799F  F5F218            btst    #2, 18h[r15].b
  FFF679A2  FCDB42            scgeu.l r4
  FFF679A5  D15501            mov.w   2[r5], [r5]
  FFF679A8  3CD101            mov.b   #1, 11h[r5]
  FFF679AB  714300            add     #0, r4, r3
  FFF679AE  2027              beq.b   loc_FFF679D5  ; XREF OUT: 0xFFF679D5:loc_FFF679D5
  FFF679B0  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF679B6  BA9C              movu.w  16h[r1], r4
  FFF679B8  FB5210210000      mov.l   #byte_2110, r5  ; XREF OUT: 0x00002110:byte_2110
  FFF679BE  6214              add     #1, r4
  FFF679C0  068454            cmp     [r5].l, r4
  FFF679C3  2912              blt.b   loc_FFF679D5  ; XREF OUT: 0xFFF679D5:loc_FFF679D5
  FFF679C5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF679CB  F056              bset    #6, [r5].b
  FFF679CD  F054              bset    #4, [r5].b
  FFF679CF  F9F40102          mov.b   #2, 1[r15]
  FFF679D3  2E28              bra.b   loc_FFF679FB  ; XREF OUT: 0xFFF679FB:loc_FFF679FB
loc_FFF679D5:
  ; XREF IN: 0xFFF679AE(Code_Near_Jump), 0xFFF679C3(Code_Near_Jump)
  FFF679D5  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF679DB  6103              cmp     #0, r3
  FFF679DD  16                beq.s   loc_FFF679E3  ; XREF OUT: 0xFFF679E3:loc_FFF679E3
  FFF679DE  BA9C              movu.w  16h[r1], r4
  FFF679E0  6214              add     #1, r4
  FFF679E2  0D                bra.s   loc_FFF679E7  ; XREF OUT: 0xFFF679E7:loc_FFF679E7
loc_FFF679E3:
  ; XREF IN: 0xFFF679DD(Code_Near_Jump)
  FFF679E3  BA9C              movu.w  16h[r1], r4
  FFF679E5  6014              sub     #1, r4
loc_FFF679E7:
  ; XREF IN: 0xFFF679E2(Code_Near_Jump)
  FFF679E7  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF679ED  D5FF0102          mov.w   2[r15], 4[r15]
  FFF679F1  D7F401            mov.w   r4, 2[r15]
  FFF679F4  F056              bset    #6, [r5].b
  FFF679F6  929C              mov.w   r4, 16h[r1]
  FFF679F8  F86407            mov.b   #7, [r6]
loc_FFF679FB:
  ; XREF IN: 0xFFF679D3(Code_Near_Jump)
  FFF679FB  0573C4FA          bsr.a   sub_FFF13E6E  ; XREF OUT: 0xFFF13E6E:sub_FFF13E6E
  FFF679FF  0579C4FA          bsr.a   sub_FFF13E78  ; XREF OUT: 0xFFF13E78:sub_FFF13E78
loc_FFF67A03:
  ; XREF IN: 0xFFF67955(Code_Near_Jump), 0xFFF67962(Code_Near_Jump), 0xFFF67967(Code_Near_Jump), 0xFFF67970(Code_Near_Jump), 0xFFF6797D(Code_Near_Jump), 0xFFF67986(Code_Near_Jump)
  FFF67A03  3F6601            rtsd    #4, r6-r6
