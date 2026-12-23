; ============================================================================
; Function: sub_FFF258BD
; Address:  0xFFF258BD - 0xFFF25903 (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2661F (sub_FFF2652E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF257F9 (sub_FFF257F9) [Code_Near_Call]
;   -> 0xFFF25884 (sub_FFF25884) [Code_Near_Call]
; ============================================================================

sub_FFF258BD:
  ; XREF IN: 0xFFF2661F(Code_Near_Call)
  FFF258BD  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF258C3  F14351            bset    #3, 51h[r4].b
  FFF258C6  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF258CC  5845              movu.b  [r4], r5
  FFF258CE  6105              cmp     #0, r5
  FFF258D0  15                beq.s   loc_FFF258D5  ; XREF OUT: 0xFFF258D5:loc_FFF258D5
  FFF258D1  3928FF            bsr.w   sub_FFF257F9  ; XREF OUT: 0xFFF257F9:sub_FFF257F9
  FFF258D4  0C                bra.s   loc_FFF258D8  ; XREF OUT: 0xFFF258D8:loc_FFF258D8
loc_FFF258D5:
  ; XREF IN: 0xFFF258D0(Code_Near_Jump)
  FFF258D5  39AFFF            bsr.w   sub_FFF25884  ; XREF OUT: 0xFFF25884:sub_FFF25884
loc_FFF258D8:
  ; XREF IN: 0xFFF258D4(Code_Near_Jump)
  FFF258D8  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF258DE  F55707            btst    #7, 7[r5].b
  FFF258E1  2121              bne.b   loc_FFF25902  ; XREF OUT: 0xFFF25902:loc_FFF25902
  FFF258E3  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF258E9  5845              movu.b  [r4], r5
  FFF258EB  6105              cmp     #0, r5
  FFF258ED  2015              beq.b   loc_FFF25902  ; XREF OUT: 0xFFF25902:loc_FFF25902
  FFF258EF  8AC5              mov.b   0Ah[r4], r5
  FFF258F1  6105              cmp     #0, r5
  FFF258F3  1E                bne.s   loc_FFF258F9  ; XREF OUT: 0xFFF258F9:loc_FFF258F9
  FFF258F4  8ACD              mov.b   0Bh[r4], r5
  FFF258F6  6105              cmp     #0, r5
  FFF258F8  12                beq.s   loc_FFF25902  ; XREF OUT: 0xFFF25902:loc_FFF25902
loc_FFF258F9:
  ; XREF IN: 0xFFF258F3(Code_Near_Jump)
  FFF258F9  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF258FF  F14251            bset    #2, 51h[r4].b
loc_FFF25902:
  ; XREF IN: 0xFFF258E1(Code_Near_Jump), 0xFFF258ED(Code_Near_Jump), 0xFFF258F8(Code_Near_Jump)
  FFF25902  02                rts
