; ============================================================================
; Function: sub_FFF244AA
; Address:  0xFFF244AA - 0xFFF24542 (size=152 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF06863 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFF1C25F (sub_FFF1C24C) [Code_Near_Call]
;   <- 0xFFF1C2B8 (sub_FFF1C280) [Code_Near_Call]
;   <- 0xFFF28EA4 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28FAA (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29115 (sub_FFF28FBC) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
;   -> 0xFFF1CF3E (sub_FFF1CF3E) [Code_Near_Call]
;   -> 0xFFF24542 (sub_FFF24542) [Code_Near_Call]
;   -> 0xFFF24545 (sub_FFF24545) [Code_Near_Call]
;   -> 0xFFF24564 (sub_FFF24564) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
;   -> 0xFFF24496 (sub_FFF24496) [Code_Near_Call]
; ============================================================================

sub_FFF244AA:
  ; XREF IN: 0xFFF06863(Code_Near_Call), 0xFFF1C25F(Code_Near_Call), 0xFFF1C2B8(Code_Near_Call), 0xFFF28EA4(Code_Near_Call), 0xFFF28FAA(Code_Near_Call), 0xFFF29115(Code_Near_Call)
  FFF244AA  6E67              pushm   r6-r7
  FFF244AC  FB4219AB0000      mov.l   #byte_AB19, r4  ; XREF OUT: 0x0000AB19:byte_AB19
  FFF244B2  5845              movu.b  [r4], r5
  FFF244B4  EF17              mov.l   r1, r7
  FFF244B6  6606              mov.l   #0, r6
  FFF244B8  6105              cmp     #0, r5
  FFF244BA  200F              beq.b   loc_FFF244C9  ; XREF OUT: 0xFFF244C9:loc_FFF244C9
  FFF244BC  050E4804          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF244C0  6101              cmp     #0, r1
  FFF244C2  1F                bne.s   loc_FFF244C9  ; XREF OUT: 0xFFF244C9:loc_FFF244C9
  FFF244C3  6601              mov.l   #0, r1
  FFF244C5  05798AFF          bsr.a   sub_FFF1CF3E  ; XREF OUT: 0xFFF1CF3E:sub_FFF1CF3E
loc_FFF244C9:
  ; XREF IN: 0xFFF244BA(Code_Near_Jump), 0xFFF244C2(Code_Near_Jump)
  FFF244C9  FB5217AB0000      mov.l   #byte_AB17, r5  ; XREF OUT: 0x0000AB17:byte_AB17
  FFF244CF  F457              btst    #7, [r5].b
  FFF244D1  FCDB42            scgeu.l r4
  FFF244D4  EF43              mov.l   r4, r3
  FFF244D6  FB4E01C008        mov.l   #byte_8C001, r4  ; XREF OUT: 0x0008C001:byte_8C001
  FFF244DB  F54040            btst    #0, 40h[r4].b
  FFF244DE  2136              bne.b   loc_FFF24514  ; XREF OUT: 0xFFF24514:loc_FFF24514
  FFF244E0  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF244E6  F04D              bclr    #5, [r4].b
  FFF244E8  6103              cmp     #0, r3
  FFF244EA  201F              beq.b   loc_FFF24509  ; XREF OUT: 0xFFF24509:loc_FFF24509
  FFF244EC  F456              btst    #6, [r5].b
  FFF244EE  2114              bne.b   loc_FFF24502  ; XREF OUT: 0xFFF24502:loc_FFF24502
  FFF244F0  395200            bsr.w   sub_FFF24542  ; XREF OUT: 0xFFF24542:sub_FFF24542
  FFF244F3  EF16              mov.l   r1, r6
  FFF244F5  6101              cmp     #0, r1
  FFF244F7  2142              bne.b   loc_FFF24539  ; XREF OUT: 0xFFF24539:loc_FFF24539
  FFF244F9  FB5217AB0000      mov.l   #byte_AB17, r5  ; XREF OUT: 0x0000AB17:byte_AB17
  FFF244FF  F056              bset    #6, [r5].b
  FFF24501  08                bra.s   loc_FFF24509  ; XREF OUT: 0xFFF24509:loc_FFF24509
loc_FFF24502:
  ; XREF IN: 0xFFF244EE(Code_Near_Jump)
  FFF24502  394300            bsr.w   sub_FFF24545  ; XREF OUT: 0xFFF24545:sub_FFF24545
  FFF24505  EF16              mov.l   r1, r6
  FFF24507  2E32              bra.b   loc_FFF24539  ; XREF OUT: 0xFFF24539:loc_FFF24539
loc_FFF24509:
  ; XREF IN: 0xFFF244EA(Code_Near_Jump), 0xFFF24501(Code_Near_Jump)
  FFF24509  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF2450F  3C5200            mov.b   #0, 2[r5]
  FFF24512  2E27              bra.b   loc_FFF24539  ; XREF OUT: 0xFFF24539:loc_FFF24539
loc_FFF24514:
  ; XREF IN: 0xFFF244DE(Code_Near_Jump)
  FFF24514  6103              cmp     #0, r3
  FFF24516  2112              bne.b   loc_FFF24528  ; XREF OUT: 0xFFF24528:loc_FFF24528
  FFF24518  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF2451E  B0B4              movu.b  2[r3], r4
  FFF24520  6134              cmp     #3, r4
  FFF24522  2917              blt.b   loc_FFF24539  ; XREF OUT: 0xFFF24539:loc_FFF24539
  FFF24524  F057              bset    #7, [r5].b
  FFF24526  2E13              bra.b   loc_FFF24539  ; XREF OUT: 0xFFF24539:loc_FFF24539
loc_FFF24528:
  ; XREF IN: 0xFFF24516(Code_Near_Jump)
  FFF24528  F456              btst    #6, [r5].b
  FFF2452A  200F              beq.b   loc_FFF24539  ; XREF OUT: 0xFFF24539:loc_FFF24539
  FFF2452C  5B77              movu.b  r7, r7
  FFF2452E  6107              cmp     #0, r7
  FFF24530  14                beq.s   loc_FFF24534  ; XREF OUT: 0xFFF24534:loc_FFF24534
  FFF24531  393300            bsr.w   sub_FFF24564  ; XREF OUT: 0xFFF24564:sub_FFF24564
loc_FFF24534:
  ; XREF IN: 0xFFF24530(Code_Near_Jump)
  FFF24534  3952FE            bsr.w   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF24537  6616              mov.l   #1, r6
loc_FFF24539:
  ; XREF IN: 0xFFF244F7(Code_Near_Jump), 0xFFF24507(Code_Near_Jump), 0xFFF24512(Code_Near_Jump), 0xFFF24522(Code_Near_Jump), 0xFFF24526(Code_Near_Jump), 0xFFF2452A(Code_Near_Jump)
  FFF24539  6106              cmp     #0, r6
  FFF2453B  14                beq.s   loc_FFF2453F  ; XREF OUT: 0xFFF2453F:loc_FFF2453F
  FFF2453C  395AFF            bsr.w   sub_FFF24496  ; XREF OUT: 0xFFF24496:sub_FFF24496
loc_FFF2453F:
  ; XREF IN: 0xFFF2453B(Code_Near_Jump)
  FFF2453F  3F6702            rtsd    #8, r6-r7
