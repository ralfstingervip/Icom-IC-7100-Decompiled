; ============================================================================
; Function: sub_FFF1F4C7
; Address:  0xFFF1F4C7 - 0xFFF1F5D7 (size=272 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D03 (sub_FFF28C7C) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF56BD9 (sub_FFF56BD9) [Code_Near_Call]
;   -> 0xFFF56BCE (sub_FFF56BCE) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF1F4C7:
  ; XREF IN: 0xFFF28D03(Code_Near_Call)
  FFF1F4C7  7EA6              push.l  r6
  FFF1F4C9  FB62C5D70000      mov.l   #byte_D7C5, r6  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF1F4CF  F467              btst    #7, [r6].b
  FFF1F4D1  3AFF00            beq.w   loc_FFF1F5D0  ; XREF OUT: 0xFFF1F5D0:loc_FFF1F5D0
  FFF1F4D4  F466              btst    #6, [r6].b
  FFF1F4D6  204B              beq.b   loc_FFF1F521  ; XREF OUT: 0xFFF1F521:loc_FFF1F521
  FFF1F4D8  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1F4DE  B345              movu.b  0Ch[r4], r5
  FFF1F4E0  7555FA            cmp     #-6, r5
  FFF1F4E3  233E              bltu.b  loc_FFF1F521  ; XREF OUT: 0xFFF1F521:loc_FFF1F521
  FFF1F4E5  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF1F4EB  5845              movu.b  [r4], r5
  FFF1F4ED  6105              cmp     #0, r5
  FFF1F4EF  16                beq.s   loc_FFF1F4F5  ; XREF OUT: 0xFFF1F4F5:loc_FFF1F4F5
  FFF1F4F0  05E97603          bsr.a   sub_FFF56BD9  ; XREF OUT: 0xFFF56BD9:sub_FFF56BD9
  FFF1F4F4  0D                bra.s   loc_FFF1F4F9  ; XREF OUT: 0xFFF1F4F9:loc_FFF1F4F9
loc_FFF1F4F5:
  ; XREF IN: 0xFFF1F4EF(Code_Near_Jump)
  FFF1F4F5  05D97603          bsr.a   sub_FFF56BCE  ; XREF OUT: 0xFFF56BCE:sub_FFF56BCE
loc_FFF1F4F9:
  ; XREF IN: 0xFFF1F4F4(Code_Near_Jump)
  FFF1F4F9  6101              cmp     #0, r1
  FFF1F4FB  2118              bne.b   loc_FFF1F513  ; XREF OUT: 0xFFF1F513:loc_FFF1F513
  FFF1F4FD  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1F503  F456              btst    #6, [r5].b
  FFF1F505  1F                bne.s   loc_FFF1F50C  ; XREF OUT: 0xFFF1F50C:loc_FFF1F50C
  FFF1F506  6611              mov.l   #1, r1
  FFF1F508  0523D602          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
loc_FFF1F50C:
  ; XREF IN: 0xFFF1F505(Code_Near_Jump)
  FFF1F50C  051EE302          bsr.a   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF1F510  6631              mov.l   #3, r1
  FFF1F512  0B                bra.s   loc_FFF1F515  ; XREF OUT: 0xFFF1F515:loc_FFF1F515
loc_FFF1F513:
  ; XREF IN: 0xFFF1F4FB(Code_Near_Jump)
  FFF1F513  6621              mov.l   #2, r1
loc_FFF1F515:
  ; XREF IN: 0xFFF1F512(Code_Near_Jump)
  FFF1F515  05BB66FE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF1F519  0556CA01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F51D  F06E              bclr    #6, [r6].b
  FFF1F51F  F06F              bclr    #7, [r6].b
loc_FFF1F521:
  ; XREF IN: 0xFFF1F4D6(Code_Near_Jump), 0xFFF1F4E3(Code_Near_Jump)
  FFF1F521  FB52DEB10000      mov.l   #byte_B1DE, r5  ; XREF OUT: 0x0000B1DE:byte_B1DE
  FFF1F527  F55102            btst    #1, 2[r5].b
  FFF1F52A  3B8300            bne.w   loc_FFF1F5AD  ; XREF OUT: 0xFFF1F5AD:loc_FFF1F5AD
  FFF1F52D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F533  F452              btst    #2, [r5].b
  FFF1F535  FCDB52            scgeu.l r5
  FFF1F538  715400            add     #0, r5, r4
  FFF1F53B  2119              bne.b   loc_FFF1F554  ; XREF OUT: 0xFFF1F554:loc_FFF1F554
  FFF1F53D  FB32D8C20000      mov.l   #byte_C2D8, r3  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF1F543  5835              movu.b  [r3], r5
  FFF1F545  6175              cmp     #7, r5
  FFF1F547  210D              bne.b   loc_FFF1F554  ; XREF OUT: 0xFFF1F554:loc_FFF1F554
  FFF1F549  FB523FAA0000      mov.l   #byte_AA3F, r5  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF1F54F  F55601            btst    #6, 1[r5].b
  FFF1F552  215B              bne.b   loc_FFF1F5AD  ; XREF OUT: 0xFFF1F5AD:loc_FFF1F5AD
loc_FFF1F554:
  ; XREF IN: 0xFFF1F53B(Code_Near_Jump), 0xFFF1F547(Code_Near_Jump)
  FFF1F554  6104              cmp     #0, r4
  FFF1F556  2119              bne.b   loc_FFF1F56F  ; XREF OUT: 0xFFF1F56F:loc_FFF1F56F
  FFF1F558  FB32D8C20000      mov.l   #byte_C2D8, r3  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF1F55E  B03D              movu.b  1[r3], r5
  FFF1F560  6175              cmp     #7, r5
  FFF1F562  210D              bne.b   loc_FFF1F56F  ; XREF OUT: 0xFFF1F56F:loc_FFF1F56F
  FFF1F564  FB523FAA0000      mov.l   #byte_AA3F, r5  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF1F56A  F55701            btst    #7, 1[r5].b
  FFF1F56D  2140              bne.b   loc_FFF1F5AD  ; XREF OUT: 0xFFF1F5AD:loc_FFF1F5AD
loc_FFF1F56F:
  ; XREF IN: 0xFFF1F556(Code_Near_Jump), 0xFFF1F562(Code_Near_Jump)
  FFF1F56F  F466              btst    #6, [r6].b
  FFF1F571  2150              bne.b   loc_FFF1F5C1  ; XREF OUT: 0xFFF1F5C1:loc_FFF1F5C1
  FFF1F573  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF1F579  5845              movu.b  [r4], r5
  FFF1F57B  6105              cmp     #0, r5
  FFF1F57D  16                beq.s   loc_FFF1F583  ; XREF OUT: 0xFFF1F583:loc_FFF1F583
  FFF1F57E  055B7603          bsr.a   sub_FFF56BD9  ; XREF OUT: 0xFFF56BD9:sub_FFF56BD9
  FFF1F582  0D                bra.s   loc_FFF1F587  ; XREF OUT: 0xFFF1F587:loc_FFF1F587
loc_FFF1F583:
  ; XREF IN: 0xFFF1F57D(Code_Near_Jump)
  FFF1F583  054B7603          bsr.a   sub_FFF56BCE  ; XREF OUT: 0xFFF56BCE:sub_FFF56BCE
loc_FFF1F587:
  ; XREF IN: 0xFFF1F582(Code_Near_Jump)
  FFF1F587  6101              cmp     #0, r1
  FFF1F589  2118              bne.b   loc_FFF1F5A1  ; XREF OUT: 0xFFF1F5A1:loc_FFF1F5A1
  FFF1F58B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1F591  F456              btst    #6, [r5].b
  FFF1F593  1F                bne.s   loc_FFF1F59A  ; XREF OUT: 0xFFF1F59A:loc_FFF1F59A
  FFF1F594  6611              mov.l   #1, r1
  FFF1F596  0595D502          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
loc_FFF1F59A:
  ; XREF IN: 0xFFF1F593(Code_Near_Jump)
  FFF1F59A  0590E202          bsr.a   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF1F59E  6631              mov.l   #3, r1
  FFF1F5A0  0B                bra.s   loc_FFF1F5A3  ; XREF OUT: 0xFFF1F5A3:loc_FFF1F5A3
loc_FFF1F5A1:
  ; XREF IN: 0xFFF1F589(Code_Near_Jump)
  FFF1F5A1  6621              mov.l   #2, r1
loc_FFF1F5A3:
  ; XREF IN: 0xFFF1F5A0(Code_Near_Jump)
  FFF1F5A3  052D66FE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF1F5A7  05C8C901          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F5AB  2E16              bra.b   loc_FFF1F5C1  ; XREF OUT: 0xFFF1F5C1:loc_FFF1F5C1
loc_FFF1F5AD:
  ; XREF IN: 0xFFF1F52A(Code_Near_Jump), 0xFFF1F552(Code_Near_Jump), 0xFFF1F56D(Code_Near_Jump)
  FFF1F5AD  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1F5B3  F457              btst    #7, [r5].b
  FFF1F5B5  210C              bne.b   loc_FFF1F5C1  ; XREF OUT: 0xFFF1F5C1:loc_FFF1F5C1
  FFF1F5B7  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1F5BD  F457              btst    #7, [r5].b
  FFF1F5BF  2015              beq.b   loc_FFF1F5D4  ; XREF OUT: 0xFFF1F5D4:loc_FFF1F5D4
loc_FFF1F5C1:
  ; XREF IN: 0xFFF1F571(Code_Near_Jump), 0xFFF1F5AB(Code_Near_Jump), 0xFFF1F5B5(Code_Near_Jump)
  FFF1F5C1  F06F              bclr    #7, [r6].b
  FFF1F5C3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F5C9  F06E              bclr    #6, [r6].b
  FFF1F5CB  F054              bset    #4, [r5].b
  FFF1F5CD  3F6601            rtsd    #4, r6-r6
loc_FFF1F5D0:
  ; XREF IN: 0xFFF1F4D1(Code_Near_Jump)
  FFF1F5D0  F06F              bclr    #7, [r6].b
  FFF1F5D2  F06E              bclr    #6, [r6].b
loc_FFF1F5D4:
  ; XREF IN: 0xFFF1F5BF(Code_Near_Jump)
  FFF1F5D4  3F6601            rtsd    #4, r6-r6
