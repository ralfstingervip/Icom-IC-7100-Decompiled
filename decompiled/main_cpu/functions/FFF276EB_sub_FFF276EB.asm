; ============================================================================
; Function: sub_FFF276EB
; Address:  0xFFF276EB - 0xFFF27798 (size=173 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF25502 (sub_FFF25502) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
; ============================================================================

sub_FFF276EB:
  ; XREF IN: 0xFFF847D0(Data_Offset)
  FFF276EB  7EA6              push.l  r6
  FFF276ED  6040              sub     #4, sp
  FFF276EF  FB1219B20000      mov.l   #byte_B219, r1  ; XREF OUT: 0x0000B219:byte_B219
  FFF276F5  6693              mov.l   #9, r3
  FFF276F7  754220            mov.l   #20h, r2 ; ' '
  FFF276FA  7F88              sstr.b
  FFF276FC  FB62F0B10000      mov.l   #byte_B1F0, r6  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF27702  596527            movu.b  27h[r6], r5
  FFF27705  EF0F              mov.l   sp, r15
  FFF27707  6475              and     #7, r5
  FFF27709  C76527            mov.b   r5, 27h[r6]
  FFF2770C  F16A27            bclr    #2, 27h[r6].b
  FFF2770F  39F3DD            bsr.w   sub_FFF25502  ; XREF OUT: 0xFFF25502:sub_FFF25502
  FFF27712  F400              btst    #0, [sp].b
  FFF27714  FCF16228          bmgeu   #4, 28h[r6].b
  FFF27718  F401              btst    #1, [sp].b
  FFF2771A  FCF56228          bmgeu   #5, 28h[r6].b
  FFF2771E  F402              btst    #2, [sp].b
  FFF27720  FCF96228          bmgeu   #6, 28h[r6].b
  FFF27724  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2772A  F403              btst    #3, [sp].b
  FFF2772C  FCFD6228          bmgeu   #7, 28h[r6].b
  FFF27730  F457              btst    #7, [r5].b
  FFF27732  2163              bne.b   loc_FFF27795  ; XREF OUT: 0xFFF27795:loc_FFF27795
  FFF27734  6040              sub     #4, sp
  FFF27736  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2773C  F456              btst    #6, [r5].b
  FFF2773E  FCDB32            scgeu.l r3
  FFF27741  FB524C080000      mov.l   #byte_84C, r5  ; XREF OUT: 0x0000084C:byte_84C
  FFF27747  EC52              mov.l   [r5], r2
  FFF27749  F80400            mov.b   #0, 8+var_8[sp]
  FFF2774C  FB1219B20000      mov.l   #byte_B219, r1  ; XREF OUT: 0x0000B219:byte_B219
  FFF27752  6604              mov.l   #0, r4
  FFF27754  394AD9            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF27757  6240              add     #4, sp
  FFF27759  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF2775F  5855              movu.b  [r5], r5
  FFF27761  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF27767  751524            mul     #24h, r5 ; '$'
  FFF2776A  4B53              add     r5, r3
  FFF2776C  B134              movu.b  4[r3], r4
  FFF2776E  FB22C5B6F9FF      mov.l   #unk_FFF9B6C5, r2  ; XREF OUT: 0xFFF9B6C5:unk_FFF9B6C5
  FFF27774  64F4              and     #0Fh, r4
  FFF27776  FEC425            movu.b  [r4, r2], r5
  FFF27779  596427            movu.b  27h[r6], r4
  FFF2777C  75251F            and     #1Fh, r5
  FFF2777F  6474              and     #7, r4
  FFF27781  6C35              shll    #3, r5
  FFF27783  5754              or      r5, r4
  FFF27785  C76427            mov.b   r4, 27h[r6]
  FFF27788  F53705            btst    #7, 5[r3].b
  FFF2778B  17                beq.s   loc_FFF27792  ; XREF OUT: 0xFFF27792:loc_FFF27792
  FFF2778C  F16227            bset    #2, 27h[r6].b
  FFF2778F  3F6602            rtsd    #8, r6-r6
loc_FFF27792:
  ; XREF IN: 0xFFF2778B(Code_Near_Jump)
  FFF27792  F16A27            bclr    #2, 27h[r6].b
loc_FFF27795:
  ; XREF IN: 0xFFF27732(Code_Near_Jump)
  FFF27795  3F6602            rtsd    #8, r6-r6
