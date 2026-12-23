; ============================================================================
; Function: sub_FFF6F1C6
; Address:  0xFFF6F1C6 - 0xFFF6F249 (size=131 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6EDEF (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EE2D (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EE60 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EED5 (sub_FFF6ED05) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF6F1C6:
  ; XREF IN: 0xFFF6EDEF(Code_Near_Call), 0xFFF6EE2D(Code_Near_Call), 0xFFF6EE60(Code_Near_Call), 0xFFF6EED5(Code_Near_Call)
  FFF6F1C6  7EA6              push.l  r6
  FFF6F1C8  050E7CFC          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF6F1CC  6111              cmp     #1, r1
  FFF6F1CE  2124              bne.b   loc_FFF6F1F2  ; XREF OUT: 0xFFF6F1F2:loc_FFF6F1F2
  FFF6F1D0  05F87BFC          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF6F1D4  6111              cmp     #1, r1
  FFF6F1D6  210E              bne.b   loc_FFF6F1E4  ; XREF OUT: 0xFFF6F1E4:loc_FFF6F1E4
  FFF6F1D8  FB320CD40000      mov.l   #byte_D40C, r3  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF6F1DE  EC34              mov.l   [r3], r4
  FFF6F1E0  B136              movu.b  4[r3], r6
  FFF6F1E2  2E20              bra.b   loc_FFF6F202  ; XREF OUT: 0xFFF6F202:loc_FFF6F202
loc_FFF6F1E4:
  ; XREF IN: 0xFFF6F1D6(Code_Near_Jump)
  FFF6F1E4  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF6F1EA  EE443302          mov.l   8CCh[r4], r4
  FFF6F1EE  6686              mov.l   #8, r6
  FFF6F1F0  2E14              bra.b   loc_FFF6F204  ; XREF OUT: 0xFFF6F204:loc_FFF6F204
loc_FFF6F1F2:
  ; XREF IN: 0xFFF6F1CE(Code_Near_Jump)
  FFF6F1F2  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF6F1F8  FB32EAD50000      mov.l   #byte_D5EA, r3  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF6F1FE  EC54              mov.l   [r5], r4
  FFF6F200  B236              movu.b  8[r3], r6
loc_FFF6F202:
  ; XREF IN: 0xFFF6F1E2(Code_Near_Jump)
  FFF6F202  64F6              and     #0Fh, r6
loc_FFF6F204:
  ; XREF IN: 0xFFF6F1F0(Code_Near_Jump)
  FFF6F204  FB22E0270000      mov.l   #byte_27E0, r2  ; XREF OUT: 0x000027E0:byte_27E0
  FFF6F20A  EC25              mov.l   [r2], r5
  FFF6F20C  FF0354            sub     r5, r4, r3
  FFF6F20F  4745              cmp     r4, r5
  FFF6F211  2506              bleu.b  loc_FFF6F217  ; XREF OUT: 0xFFF6F217:loc_FFF6F217
  FFF6F213  FC0735            neg     r3, r5
  FFF6F216  0B                bra.s   loc_FFF6F219  ; XREF OUT: 0xFFF6F219:loc_FFF6F219
loc_FFF6F217:
  ; XREF IN: 0xFFF6F211(Code_Near_Jump)
  FFF6F217  EF35              mov.l   r3, r5
loc_FFF6F219:
  ; XREF IN: 0xFFF6F216(Code_Near_Jump)
  FFF6F219  76058813          cmp     #1388h, r5
  FFF6F21D  2227              bgeu.b  loc_FFF6F244  ; XREF OUT: 0xFFF6F244:loc_FFF6F244
  FFF6F21F  B121              movu.b  4[r2], r1
  FFF6F221  4761              cmp     r6, r1
  FFF6F223  2014              beq.b   loc_FFF6F237  ; XREF OUT: 0xFFF6F237:loc_FFF6F237
  FFF6F225  0554F2F9          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF6F229  6111              cmp     #1, r1
  FFF6F22B  2119              bne.b   loc_FFF6F244  ; XREF OUT: 0xFFF6F244:loc_FFF6F244
  FFF6F22D  EF61              mov.l   r6, r1
  FFF6F22F  054AF2F9          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF6F233  6111              cmp     #1, r1
  FFF6F235  210F              bne.b   loc_FFF6F244  ; XREF OUT: 0xFFF6F244:loc_FFF6F244
loc_FFF6F237:
  ; XREF IN: 0xFFF6F223(Code_Near_Jump)
  FFF6F237  FB22E0270000      mov.l   #byte_27E0, r2  ; XREF OUT: 0x000027E0:byte_27E0
  FFF6F23D  B12D              movu.b  5[r2], r5
  FFF6F23F  6601              mov.l   #0, r1
  FFF6F241  6105              cmp     #0, r5
  FFF6F243  13                beq.s   loc_FFF6F246  ; XREF OUT: 0xFFF6F246:loc_FFF6F246
loc_FFF6F244:
  ; XREF IN: 0xFFF6F21D(Code_Near_Jump), 0xFFF6F22B(Code_Near_Jump), 0xFFF6F235(Code_Near_Jump)
  FFF6F244  6611              mov.l   #1, r1
loc_FFF6F246:
  ; XREF IN: 0xFFF6F243(Code_Near_Jump)
  FFF6F246  3F6601            rtsd    #4, r6-r6
