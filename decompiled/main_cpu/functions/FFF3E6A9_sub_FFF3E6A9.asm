; ============================================================================
; Function: sub_FFF3E6A9
; Address:  0xFFF3E6A9 - 0xFFF3E76F (size=198 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3E43A (sub_FFF3E411) [Code_Near_Jump]
;   <- 0xFFF3E523 (sub_FFF3E4DD) [Code_Near_Call]
;   <- 0xFFF3E77A (sub_FFF3E76F) [Code_Near_Call]
;   <- 0xFFF3E8B1 (sub_FFF3E8B1) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF3E8BD (sub_FFF3E8BD) [Code_Near_Call]
;   -> 0xFFF3E37B (sub_FFF3E37B) [Code_Near_Call]
;   -> 0xFFF3E44D (sub_FFF3E44D) [Code_Near_Call]
; ============================================================================

sub_FFF3E6A9:
  ; XREF IN: 0xFFF3E43A(Code_Near_Jump), 0xFFF3E523(Code_Near_Call), 0xFFF3E77A(Code_Near_Call), 0xFFF3E8B1(Code_Near_Jump)
  FFF3E6A9  6E69              pushm   r6-r9
  FFF3E6AB  6080              sub     #8, sp
  FFF3E6AD  FB821C0A0000      mov.l   #byte_A1C, r8  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E6B3  6606              mov.l   #0, r6
  FFF3E6B5  F58712            btst    #7, 12h[r8].b
  FFF3E6B8  12                beq.s   loc_FFF3E6C2  ; XREF OUT: 0xFFF3E6C2:loc_FFF3E6C2
  FFF3E6B9  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E6BF  EC57              mov.l   [r5], r7
  FFF3E6C1  0F                bra.s   loc_FFF3E6C8  ; XREF OUT: 0xFFF3E6C8:loc_FFF3E6C8
loc_FFF3E6C2:
  ; XREF IN: 0xFFF3E6B8(Code_Near_Jump)
  FFF3E6C2  05EE0F00          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF3E6C6  EF17              mov.l   r1, r7
loc_FFF3E6C8:
  ; XREF IN: 0xFFF3E6C1(Code_Near_Jump)
  FFF3E6C8  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3E6CE  F457              btst    #7, [r5].b
  FFF3E6D0  12                beq.s   loc_FFF3E6DA  ; XREF OUT: 0xFFF3E6DA:loc_FFF3E6DA
  FFF3E6D1  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3E6D7  F452              btst    #2, [r5].b
  FFF3E6D9  1A                bne.s   loc_FFF3E6E3  ; XREF OUT: 0xFFF3E6E3:loc_FFF3E6E3
loc_FFF3E6DA:
  ; XREF IN: 0xFFF3E6D0(Code_Near_Jump)
  FFF3E6DA  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3E6E0  3CD000            mov.b   #0, 10h[r5]
loc_FFF3E6E3:
  ; XREF IN: 0xFFF3E6D9(Code_Near_Jump)
  FFF3E6E3  FB42F8090000      mov.l   #byte_9F8, r4  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E6E9  F54618            btst    #6, 18h[r4].b
  FFF3E6EC  2113              bne.b   loc_FFF3E6FF  ; XREF OUT: 0xFFF3E6FF:loc_FFF3E6FF
  FFF3E6EE  F54718            btst    #7, 18h[r4].b
  FFF3E6F1  FCDB52            scgeu.l r5
  FFF3E6F4  EF53              mov.l   r5, r3
  FFF3E6F6  F58712            btst    #7, 12h[r8].b
  FFF3E6F9  FCDB52            scgeu.l r5
  FFF3E6FC  4753              cmp     r5, r3
  FFF3E6FE  16                beq.s   loc_FFF3E704  ; XREF OUT: 0xFFF3E704:loc_FFF3E704
loc_FFF3E6FF:
  ; XREF IN: 0xFFF3E6EC(Code_Near_Jump)
  FFF3E6FF  6616              mov.l   #1, r6
  FFF3E701  F14E18            bclr    #6, 18h[r4].b
loc_FFF3E704:
  ; XREF IN: 0xFFF3E6FE(Code_Near_Jump)
  FFF3E704  FB92080A0000      mov.l   #byte_A08, r9  ; XREF OUT: 0x00000A08:byte_A08
  FFF3E70A  068497            cmp     [r9].l, r7
  FFF3E70D  1D                bne.s   loc_FFF3E712  ; XREF OUT: 0xFFF3E712:loc_FFF3E712
  FFF3E70E  6106              cmp     #0, r6
  FFF3E710  205C              beq.b   loc_FFF3E76C  ; XREF OUT: 0xFFF3E76C:loc_FFF3E76C
loc_FFF3E712:
  ; XREF IN: 0xFFF3E70D(Code_Near_Jump)
  FFF3E712  EF71              mov.l   r7, r1
  FFF3E714  058E0D00          bsr.a   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3E718  39A501            bsr.w   sub_FFF3E8BD  ; XREF OUT: 0xFFF3E8BD:sub_FFF3E8BD
  FFF3E71B  459104            cmp     4[r9], r1
  FFF3E71E  1D                bne.s   loc_FFF3E723  ; XREF OUT: 0xFFF3E723:loc_FFF3E723
  FFF3E71F  6106              cmp     #0, r6
  FFF3E721  200D              beq.b   loc_FFF3E72E  ; XREF OUT: 0xFFF3E72E:loc_FFF3E72E
loc_FFF3E723:
  ; XREF IN: 0xFFF3E71E(Code_Near_Jump)
  FFF3E723  3958FC            bsr.w   sub_FFF3E37B  ; XREF OUT: 0xFFF3E37B:sub_FFF3E37B
  FFF3E726  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3E72C  F054              bset    #4, [r5].b
loc_FFF3E72E:
  ; XREF IN: 0xFFF3E721(Code_Near_Jump)
  FFF3E72E  EF03              mov.l   sp, r3
  FFF3E730  710204            add     #8+var_4, sp, r2
  FFF3E733  EF71              mov.l   r7, r1
  FFF3E735  3918FD            bsr.w   sub_FFF3E44D  ; XREF OUT: 0xFFF3E44D:sub_FFF3E44D
  FFF3E738  459105            cmp     5[r9], r1
  FFF3E73B  2110              bne.b   loc_FFF3E74B  ; XREF OUT: 0xFFF3E74B:loc_FFF3E74B
  FFF3E73D  599306            movu.b  6[r9], r3
  FFF3E740  450304            cmp     8+var_4[sp], r3
  FFF3E743  18                bne.s   loc_FFF3E74B  ; XREF OUT: 0xFFF3E74B:loc_FFF3E74B
  FFF3E744  599307            movu.b  7[r9], r3
  FFF3E747  4403              cmp     8+var_8[sp], r3
  FFF3E749  2014              beq.b   loc_FFF3E75D  ; XREF OUT: 0xFFF3E75D:loc_FFF3E75D
loc_FFF3E74B:
  ; XREF IN: 0xFFF3E73B(Code_Near_Jump), 0xFFF3E743(Code_Near_Jump)
  FFF3E74B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3E751  F054              bset    #4, [r5].b
  FFF3E753  C5090406          mov.b   8+var_4[sp], 6[r9]
  FFF3E757  C40907            mov.b   8+var_8[sp], 7[r9]
  FFF3E75A  C79105            mov.b   r1, 5[r9]
loc_FFF3E75D:
  ; XREF IN: 0xFFF3E749(Code_Near_Jump)
  FFF3E75D  FB42F8090000      mov.l   #byte_9F8, r4  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E763  F58712            btst    #7, 12h[r8].b
  FFF3E766  FCFD4218          bmgeu   #7, 18h[r4].b
  FFF3E76A  E397              mov.l   r7, [r9]
loc_FFF3E76C:
  ; XREF IN: 0xFFF3E710(Code_Near_Jump)
  FFF3E76C  3F6906            rtsd    #18h, r6-r9
