; ============================================================================
; Function: sub_FFF68757
; Address:  0xFFF68757 - 0xFFF687D8 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E0E (sub_FFF64DFE) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF68738 (sub_FFF68738) [Code_Near_Call]
;   -> 0xFFF677F8 (sub_FFF677F8) [Code_Near_Call]
; ============================================================================

sub_FFF68757:
  ; XREF IN: 0xFFF64E0E(Code_Near_Call)
  FFF68757  7EA6              push.l  r6
  FFF68759  FB52241A0100      mov.l   #byte_11A24, r5  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6875F  5854              movu.b  [r5], r4
  FFF68761  FB62441C0100      mov.l   #byte_11C44, r6  ; XREF OUT: 0x00011C44:byte_11C44
  FFF68767  5865              movu.b  [r6], r5
  FFF68769  6144              cmp     #4, r4
  FFF6876B  200C              beq.b   loc_FFF68777  ; XREF OUT: 0xFFF68777:loc_FFF68777
  FFF6876D  6134              cmp     #3, r4
  FFF6876F  10                beq.s   loc_FFF68777  ; XREF OUT: 0xFFF68777:loc_FFF68777
  FFF68770  6105              cmp     #0, r5
  FFF68772  15                beq.s   loc_FFF68777  ; XREF OUT: 0xFFF68777:loc_FFF68777
  FFF68773  6605              mov.l   #0, r5
  FFF68775  C365              mov.b   r5, [r6]
loc_FFF68777:
  ; XREF IN: 0xFFF6876B(Code_Near_Jump), 0xFFF6876F(Code_Near_Jump), 0xFFF68772(Code_Near_Jump)
  FFF68777  6115              cmp     #1, r5
  FFF68779  17                beq.s   loc_FFF68780  ; XREF OUT: 0xFFF68780:loc_FFF68780
  FFF6877A  6125              cmp     #2, r5
  FFF6877C  201A              beq.b   loc_FFF68796  ; XREF OUT: 0xFFF68796:loc_FFF68796
  FFF6877E  2E57              bra.b   loc_FFF687D5  ; XREF OUT: 0xFFF687D5:loc_FFF687D5
loc_FFF68780:
  ; XREF IN: 0xFFF68779(Code_Near_Jump)
  FFF68780  056FBEFF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF68784  6101              cmp     #0, r1
  FFF68786  2A4F              bgt.b   loc_FFF687D5  ; XREF OUT: 0xFFF687D5:loc_FFF687D5
  FFF68788  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6878E  5845              movu.b  [r4], r5
  FFF68790  6105              cmp     #0, r5
  FFF68792  203D              beq.b   loc_FFF687CF  ; XREF OUT: 0xFFF687CF:loc_FFF687CF
  FFF68794  2E41              bra.b   loc_FFF687D5  ; XREF OUT: 0xFFF687D5:loc_FFF687D5
loc_FFF68796:
  ; XREF IN: 0xFFF6877C(Code_Near_Jump)
  FFF68796  B06D              movu.b  1[r6], r5
  FFF68798  6115              cmp     #1, r5
  FFF6879A  2113              bne.b   loc_FFF687AD  ; XREF OUT: 0xFFF687AD:loc_FFF687AD
  FFF6879C  0553BEFF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF687A0  6101              cmp     #0, r1
  FFF687A2  2A33              bgt.b   loc_FFF687D5  ; XREF OUT: 0xFFF687D5:loc_FFF687D5
  FFF687A4  3994FF            bsr.w   sub_FFF68738  ; XREF OUT: 0xFFF68738:sub_FFF68738
  FFF687A7  3C6100            mov.b   #0, 1[r6]
  FFF687AA  3F6601            rtsd    #4, r6-r6
loc_FFF687AD:
  ; XREF IN: 0xFFF6879A(Code_Near_Jump)
  FFF687AD  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF687B3  F55718            btst    #7, 18h[r5].b
  FFF687B6  2119              bne.b   loc_FFF687CF  ; XREF OUT: 0xFFF687CF:loc_FFF687CF
  FFF687B8  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF687BE  B04D              movu.b  1[r4], r5
  FFF687C0  6105              cmp     #0, r5
  FFF687C2  11                beq.s   loc_FFF687CB  ; XREF OUT: 0xFFF687CB:loc_FFF687CB
  FFF687C3  0535F0FF          bsr.a   sub_FFF677F8  ; XREF OUT: 0xFFF677F8:sub_FFF677F8
  FFF687C7  6101              cmp     #0, r1
  FFF687C9  200C              beq.b   loc_FFF687D5  ; XREF OUT: 0xFFF687D5:loc_FFF687D5
loc_FFF687CB:
  ; XREF IN: 0xFFF687C2(Code_Near_Jump)
  FFF687CB  F86401            mov.b   #1, [r6]
  FFF687CE  0F                bra.s   loc_FFF687D5  ; XREF OUT: 0xFFF687D5:loc_FFF687D5
loc_FFF687CF:
  ; XREF IN: 0xFFF68792(Code_Near_Jump), 0xFFF687B6(Code_Near_Jump)
  FFF687CF  F86400            mov.b   #0, [r6]
  FFF687D2  3F6601            rtsd    #4, r6-r6
loc_FFF687D5:
  ; XREF IN: 0xFFF6877E(Code_Near_Jump), 0xFFF68786(Code_Near_Jump), 0xFFF68794(Code_Near_Jump), 0xFFF687A2(Code_Near_Jump), 0xFFF687C9(Code_Near_Jump), 0xFFF687CE(Code_Near_Jump)
  FFF687D5  3F6601            rtsd    #4, r6-r6
