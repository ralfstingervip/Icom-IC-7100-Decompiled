; ============================================================================
; Function: sub_FFF52675
; Address:  0xFFF52675 - 0xFFF5285B (size=486 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4041A (isr_vec_111) [Code_Near_Call]
; ============================================================================

sub_FFF52675:
  ; XREF IN: 0xFFF4041A(Code_Near_Call)
  FFF52675  FB32CBE90000      mov.l   #byte_E9CB, r3  ; XREF OUT: 0x0000E9CB:byte_E9CB
  FFF5267B  5835              movu.b  [r3], r5
  FFF5267D  6105              cmp     #0, r5
  FFF5267F  17                beq.s   loc_FFF52686  ; XREF OUT: 0xFFF52686:loc_FFF52686
  FFF52680  5834              movu.b  [r3], r4
  FFF52682  6014              sub     #1, r4
  FFF52684  C334              mov.b   r4, [r3]
loc_FFF52686:
  ; XREF IN: 0xFFF5267F(Code_Near_Jump)
  FFF52686  FB32CC3F0000      mov.l   #byte_3FCC, r3  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF5268C  5C35              movu.w  [r3], r5
  FFF5268E  6105              cmp     #0, r5
  FFF52690  17                beq.s   loc_FFF52697  ; XREF OUT: 0xFFF52697:loc_FFF52697
  FFF52691  5C35              movu.w  [r3], r5
  FFF52693  6015              sub     #1, r5
  FFF52695  D335              mov.w   r5, [r3]
loc_FFF52697:
  ; XREF IN: 0xFFF52690(Code_Near_Jump)
  FFF52697  FB32CCE90000      mov.l   #byte_E9CC, r3  ; XREF OUT: 0x0000E9CC:byte_E9CC
  FFF5269D  5835              movu.b  [r3], r5
  FFF5269F  6105              cmp     #0, r5
  FFF526A1  17                beq.s   loc_FFF526A8  ; XREF OUT: 0xFFF526A8:loc_FFF526A8
  FFF526A2  5835              movu.b  [r3], r5
  FFF526A4  6015              sub     #1, r5
  FFF526A6  C335              mov.b   r5, [r3]
loc_FFF526A8:
  ; XREF IN: 0xFFF526A1(Code_Near_Jump)
  FFF526A8  FB32CE3F0000      mov.l   #byte_3FCE, r3  ; XREF OUT: 0x00003FCE:byte_3FCE
  FFF526AE  5C35              movu.w  [r3], r5
  FFF526B0  6105              cmp     #0, r5
  FFF526B2  17                beq.s   loc_FFF526B9  ; XREF OUT: 0xFFF526B9:loc_FFF526B9
  FFF526B3  5C35              movu.w  [r3], r5
  FFF526B5  6015              sub     #1, r5
  FFF526B7  D335              mov.w   r5, [r3]
loc_FFF526B9:
  ; XREF IN: 0xFFF526B2(Code_Near_Jump)
  FFF526B9  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF526BF  5835              movu.b  [r3], r5
  FFF526C1  6105              cmp     #0, r5
  FFF526C3  17                beq.s   loc_FFF526CA  ; XREF OUT: 0xFFF526CA:loc_FFF526CA
  FFF526C4  5834              movu.b  [r3], r4
  FFF526C6  6014              sub     #1, r4
  FFF526C8  C334              mov.b   r4, [r3]
loc_FFF526CA:
  ; XREF IN: 0xFFF526C3(Code_Near_Jump)
  FFF526CA  FB32D63F0000      mov.l   #byte_3FD6, r3  ; XREF OUT: 0x00003FD6:byte_3FD6
  FFF526D0  5C35              movu.w  [r3], r5
  FFF526D2  6105              cmp     #0, r5
  FFF526D4  17                beq.s   loc_FFF526DB  ; XREF OUT: 0xFFF526DB:loc_FFF526DB
  FFF526D5  5C35              movu.w  [r3], r5
  FFF526D7  6015              sub     #1, r5
  FFF526D9  D335              mov.w   r5, [r3]
loc_FFF526DB:
  ; XREF IN: 0xFFF526D4(Code_Near_Jump)
  FFF526DB  FB22DBE90000      mov.l   #byte_E9DB, r2  ; XREF OUT: 0x0000E9DB:byte_E9DB
  FFF526E1  5824              movu.b  [r2], r4
  FFF526E3  6214              add     #1, r4
  FFF526E5  C324              mov.b   r4, [r2]
  FFF526E7  5825              movu.b  [r2], r5
  FFF526E9  FD74C503          tst     #3, r5
  FFF526ED  3B6D01            bne.w   loc_FFF5285A  ; XREF OUT: 0xFFF5285A:loc_FFF5285A
  FFF526F0  FB32D7E90000      mov.l   #byte_E9D7, r3  ; XREF OUT: 0x0000E9D7:byte_E9D7
  FFF526F6  5835              movu.b  [r3], r5
  FFF526F8  6105              cmp     #0, r5
  FFF526FA  17                beq.s   loc_FFF52701  ; XREF OUT: 0xFFF52701:loc_FFF52701
  FFF526FB  5834              movu.b  [r3], r4
  FFF526FD  6014              sub     #1, r4
  FFF526FF  C334              mov.b   r4, [r3]
loc_FFF52701:
  ; XREF IN: 0xFFF526FA(Code_Near_Jump)
  FFF52701  FB32D9E90000      mov.l   #byte_E9D9, r3  ; XREF OUT: 0x0000E9D9:byte_E9D9
  FFF52707  5835              movu.b  [r3], r5
  FFF52709  6215              add     #1, r5
  FFF5270B  C335              mov.b   r5, [r3]
  FFF5270D  FB32DAE90000      mov.l   #byte_E9DA, r3  ; XREF OUT: 0x0000E9DA:byte_E9DA
  FFF52713  5835              movu.b  [r3], r5
  FFF52715  6105              cmp     #0, r5
  FFF52717  17                beq.s   loc_FFF5271E  ; XREF OUT: 0xFFF5271E:loc_FFF5271E
  FFF52718  5834              movu.b  [r3], r4
  FFF5271A  6014              sub     #1, r4
  FFF5271C  C334              mov.b   r4, [r3]
loc_FFF5271E:
  ; XREF IN: 0xFFF52717(Code_Near_Jump)
  FFF5271E  FB32CA3F0000      mov.l   #byte_3FCA, r3  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF52724  5C35              movu.w  [r3], r5
  FFF52726  6105              cmp     #0, r5
  FFF52728  17                beq.s   loc_FFF5272F  ; XREF OUT: 0xFFF5272F:loc_FFF5272F
  FFF52729  5C34              movu.w  [r3], r4
  FFF5272B  6014              sub     #1, r4
  FFF5272D  D334              mov.w   r4, [r3]
loc_FFF5272F:
  ; XREF IN: 0xFFF52728(Code_Near_Jump)
  FFF5272F  5825              movu.b  [r2], r5
  FFF52731  7555C8            cmp     #-38h, r5
  FFF52734  2805              bge.b   loc_FFF52739  ; XREF OUT: 0xFFF52739:loc_FFF52739
  FFF52736  382401            bra.w   loc_FFF5285A  ; XREF OUT: 0xFFF5285A:loc_FFF5285A
loc_FFF52739:
  ; XREF IN: 0xFFF52734(Code_Near_Jump)
  FFF52739  FB32C9E90000      mov.l   #byte_E9C9, r3  ; XREF OUT: 0x0000E9C9:byte_E9C9
  FFF5273F  5835              movu.b  [r3], r5
  FFF52741  6105              cmp     #0, r5
  FFF52743  17                beq.s   loc_FFF5274A  ; XREF OUT: 0xFFF5274A:loc_FFF5274A
  FFF52744  5835              movu.b  [r3], r5
  FFF52746  6015              sub     #1, r5
  FFF52748  C335              mov.b   r5, [r3]
loc_FFF5274A:
  ; XREF IN: 0xFFF52743(Code_Near_Jump)
  FFF5274A  FB32D6E90000      mov.l   #byte_E9D6, r3  ; XREF OUT: 0x0000E9D6:byte_E9D6
  FFF52750  5835              movu.b  [r3], r5
  FFF52752  6105              cmp     #0, r5
  FFF52754  17                beq.s   loc_FFF5275B  ; XREF OUT: 0xFFF5275B:loc_FFF5275B
  FFF52755  5835              movu.b  [r3], r5
  FFF52757  6015              sub     #1, r5
  FFF52759  C335              mov.b   r5, [r3]
loc_FFF5275B:
  ; XREF IN: 0xFFF52754(Code_Near_Jump)
  FFF5275B  FB32CAE90000      mov.l   #byte_E9CA, r3  ; XREF OUT: 0x0000E9CA:byte_E9CA
  FFF52761  5835              movu.b  [r3], r5
  FFF52763  6215              add     #1, r5
  FFF52765  C335              mov.b   r5, [r3]
  FFF52767  FB32D8E90000      mov.l   #byte_E9D8, r3  ; XREF OUT: 0x0000E9D8:byte_E9D8
  FFF5276D  5835              movu.b  [r3], r5
  FFF5276F  6215              add     #1, r5
  FFF52771  C335              mov.b   r5, [r3]
  FFF52773  FB32DCE90000      mov.l   #byte_E9DC, r3  ; XREF OUT: 0x0000E9DC:byte_E9DC
  FFF52779  F82400            mov.b   #0, [r2]
  FFF5277C  5835              movu.b  [r3], r5
  FFF5277E  6215              add     #1, r5
  FFF52780  C335              mov.b   r5, [r3]
  FFF52782  5835              movu.b  [r3], r5
  FFF52784  6155              cmp     #5, r5
  FFF52786  2805              bge.b   loc_FFF5278B  ; XREF OUT: 0xFFF5278B:loc_FFF5278B
  FFF52788  38D200            bra.w   loc_FFF5285A  ; XREF OUT: 0xFFF5285A:loc_FFF5285A
loc_FFF5278B:
  ; XREF IN: 0xFFF52786(Code_Near_Jump)
  FFF5278B  F83400            mov.b   #0, [r3]
  FFF5278E  FB32D03F0000      mov.l   #byte_3FD0, r3  ; XREF OUT: 0x00003FD0:byte_3FD0
  FFF52794  5C35              movu.w  [r3], r5
  FFF52796  6105              cmp     #0, r5
  FFF52798  17                beq.s   loc_FFF5279F  ; XREF OUT: 0xFFF5279F:loc_FFF5279F
  FFF52799  5C34              movu.w  [r3], r4
  FFF5279B  6014              sub     #1, r4
  FFF5279D  D334              mov.w   r4, [r3]
loc_FFF5279F:
  ; XREF IN: 0xFFF52798(Code_Near_Jump)
  FFF5279F  FB32CEE90000      mov.l   #byte_E9CE, r3  ; XREF OUT: 0x0000E9CE:byte_E9CE
  FFF527A5  5835              movu.b  [r3], r5
  FFF527A7  6105              cmp     #0, r5
  FFF527A9  17                beq.s   loc_FFF527B0  ; XREF OUT: 0xFFF527B0:loc_FFF527B0
  FFF527AA  5835              movu.b  [r3], r5
  FFF527AC  6015              sub     #1, r5
  FFF527AE  C335              mov.b   r5, [r3]
loc_FFF527B0:
  ; XREF IN: 0xFFF527A9(Code_Near_Jump)
  FFF527B0  FB32CFE90000      mov.l   #byte_E9CF, r3  ; XREF OUT: 0x0000E9CF:byte_E9CF
  FFF527B6  5835              movu.b  [r3], r5
  FFF527B8  6105              cmp     #0, r5
  FFF527BA  17                beq.s   loc_FFF527C1  ; XREF OUT: 0xFFF527C1:loc_FFF527C1
  FFF527BB  5835              movu.b  [r3], r5
  FFF527BD  6015              sub     #1, r5
  FFF527BF  C335              mov.b   r5, [r3]
loc_FFF527C1:
  ; XREF IN: 0xFFF527BA(Code_Near_Jump)
  FFF527C1  FB32D0E90000      mov.l   #byte_E9D0, r3  ; XREF OUT: 0x0000E9D0:byte_E9D0
  FFF527C7  5835              movu.b  [r3], r5
  FFF527C9  6105              cmp     #0, r5
  FFF527CB  17                beq.s   loc_FFF527D2  ; XREF OUT: 0xFFF527D2:loc_FFF527D2
  FFF527CC  5835              movu.b  [r3], r5
  FFF527CE  6015              sub     #1, r5
  FFF527D0  C335              mov.b   r5, [r3]
loc_FFF527D2:
  ; XREF IN: 0xFFF527CB(Code_Near_Jump)
  FFF527D2  FB32D1E90000      mov.l   #byte_E9D1, r3  ; XREF OUT: 0x0000E9D1:byte_E9D1
  FFF527D8  5835              movu.b  [r3], r5
  FFF527DA  6105              cmp     #0, r5
  FFF527DC  17                beq.s   loc_FFF527E3  ; XREF OUT: 0xFFF527E3:loc_FFF527E3
  FFF527DD  5835              movu.b  [r3], r5
  FFF527DF  6015              sub     #1, r5
  FFF527E1  C335              mov.b   r5, [r3]
loc_FFF527E3:
  ; XREF IN: 0xFFF527DC(Code_Near_Jump)
  FFF527E3  FB32D2E90000      mov.l   #byte_E9D2, r3  ; XREF OUT: 0x0000E9D2:byte_E9D2
  FFF527E9  5835              movu.b  [r3], r5
  FFF527EB  6105              cmp     #0, r5
  FFF527ED  17                beq.s   loc_FFF527F4  ; XREF OUT: 0xFFF527F4:loc_FFF527F4
  FFF527EE  5835              movu.b  [r3], r5
  FFF527F0  6015              sub     #1, r5
  FFF527F2  C335              mov.b   r5, [r3]
loc_FFF527F4:
  ; XREF IN: 0xFFF527ED(Code_Near_Jump)
  FFF527F4  FB32D3E90000      mov.l   #byte_E9D3, r3  ; XREF OUT: 0x0000E9D3:byte_E9D3
  FFF527FA  5835              movu.b  [r3], r5
  FFF527FC  6105              cmp     #0, r5
  FFF527FE  17                beq.s   loc_FFF52805  ; XREF OUT: 0xFFF52805:loc_FFF52805
  FFF527FF  5834              movu.b  [r3], r4
  FFF52801  6014              sub     #1, r4
  FFF52803  C334              mov.b   r4, [r3]
loc_FFF52805:
  ; XREF IN: 0xFFF527FE(Code_Near_Jump)
  FFF52805  FB32D43F0000      mov.l   #byte_3FD4, r3  ; XREF OUT: 0x00003FD4:byte_3FD4
  FFF5280B  5C35              movu.w  [r3], r5
  FFF5280D  6105              cmp     #0, r5
  FFF5280F  17                beq.s   loc_FFF52816  ; XREF OUT: 0xFFF52816:loc_FFF52816
  FFF52810  5C34              movu.w  [r3], r4
  FFF52812  6014              sub     #1, r4
  FFF52814  D334              mov.w   r4, [r3]
loc_FFF52816:
  ; XREF IN: 0xFFF5280F(Code_Near_Jump)
  FFF52816  FB32D23F0000      mov.l   #byte_3FD2, r3  ; XREF OUT: 0x00003FD2:byte_3FD2
  FFF5281C  5C35              movu.w  [r3], r5
  FFF5281E  6105              cmp     #0, r5
  FFF52820  17                beq.s   loc_FFF52827  ; XREF OUT: 0xFFF52827:loc_FFF52827
  FFF52821  5C35              movu.w  [r3], r5
  FFF52823  6015              sub     #1, r5
  FFF52825  D335              mov.w   r5, [r3]
loc_FFF52827:
  ; XREF IN: 0xFFF52820(Code_Near_Jump)
  FFF52827  FB32D4E90000      mov.l   #byte_E9D4, r3  ; XREF OUT: 0x0000E9D4:byte_E9D4
  FFF5282D  5835              movu.b  [r3], r5
  FFF5282F  6105              cmp     #0, r5
  FFF52831  17                beq.s   loc_FFF52838  ; XREF OUT: 0xFFF52838:loc_FFF52838
  FFF52832  5835              movu.b  [r3], r5
  FFF52834  6015              sub     #1, r5
  FFF52836  C335              mov.b   r5, [r3]
loc_FFF52838:
  ; XREF IN: 0xFFF52831(Code_Near_Jump)
  FFF52838  FB32D5E90000      mov.l   #byte_E9D5, r3  ; XREF OUT: 0x0000E9D5:byte_E9D5
  FFF5283E  5835              movu.b  [r3], r5
  FFF52840  6105              cmp     #0, r5
  FFF52842  17                beq.s   loc_FFF52849  ; XREF OUT: 0xFFF52849:loc_FFF52849
  FFF52843  5834              movu.b  [r3], r4
  FFF52845  6014              sub     #1, r4
  FFF52847  C334              mov.b   r4, [r3]
loc_FFF52849:
  ; XREF IN: 0xFFF52842(Code_Near_Jump)
  FFF52849  FB32C83F0000      mov.l   #byte_3FC8, r3  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF5284F  5C35              movu.w  [r3], r5
  FFF52851  6105              cmp     #0, r5
  FFF52853  17                beq.s   loc_FFF5285A  ; XREF OUT: 0xFFF5285A:loc_FFF5285A
  FFF52854  5C35              movu.w  [r3], r5
  FFF52856  6015              sub     #1, r5
  FFF52858  D335              mov.w   r5, [r3]
loc_FFF5285A:
  ; XREF IN: 0xFFF526ED(Code_Near_Jump), 0xFFF52736(Code_Near_Jump), 0xFFF52788(Code_Near_Jump), 0xFFF52853(Code_Near_Jump)
  FFF5285A  02                rts
