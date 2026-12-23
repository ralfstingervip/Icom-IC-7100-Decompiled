; ============================================================================
; Function: sub_FFF42A6F
; Address:  0xFFF42A6F - 0xFFF42B44 (size=213 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D69 (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF425F8 (sub_FFF425F8) [Code_Near_Call]
; ============================================================================

sub_FFF42A6F:
  ; XREF IN: 0xFFF28D69(Code_Near_Call)
  FFF42A6F  6E67              pushm   r6-r7
  FFF42A71  6607              mov.l   #0, r7
  FFF42A73  395CFB            bsr.w   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF42A76  EF76              mov.l   r7, r6
  FFF42A78  6101              cmp     #0, r1
  FFF42A7A  3B9900            bne.w   loc_FFF42B13  ; XREF OUT: 0xFFF42B13:loc_FFF42B13
  FFF42A7D  055943FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF42A81  6101              cmp     #0, r1
  FFF42A83  2144              bne.b   loc_FFF42AC7  ; XREF OUT: 0xFFF42AC7:loc_FFF42AC7
  FFF42A85  3973FB            bsr.w   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF42A88  6101              cmp     #0, r1
  FFF42A8A  2020              beq.b   loc_FFF42AAA  ; XREF OUT: 0xFFF42AAA:loc_FFF42AAA
  FFF42A8C  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42A92  F457              btst    #7, [r5].b
  FFF42A94  15                beq.s   loc_FFF42A99  ; XREF OUT: 0xFFF42A99:loc_FFF42A99
  FFF42A95  6626              mov.l   #2, r6
  FFF42A97  2E36              bra.b   loc_FFF42ACD  ; XREF OUT: 0xFFF42ACD:loc_FFF42ACD
loc_FFF42A99:
  ; XREF IN: 0xFFF42A94(Code_Near_Jump)
  FFF42A99  F454              btst    #4, [r5].b
  FFF42A9B  202C              beq.b   loc_FFF42AC7  ; XREF OUT: 0xFFF42AC7:loc_FFF42AC7
  FFF42A9D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF42AA3  F55732            btst    #7, 32h[r5].b
  FFF42AA6  203C              beq.b   loc_FFF42AE2  ; XREF OUT: 0xFFF42AE2:loc_FFF42AE2
  FFF42AA8  2E1F              bra.b   loc_FFF42AC7  ; XREF OUT: 0xFFF42AC7:loc_FFF42AC7
loc_FFF42AAA:
  ; XREF IN: 0xFFF42A8A(Code_Near_Jump)
  FFF42AAA  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42AB0  F457              btst    #7, [r5].b
  FFF42AB2  14                beq.s   loc_FFF42AB6  ; XREF OUT: 0xFFF42AB6:loc_FFF42AB6
  FFF42AB3  6657              mov.l   #5, r7
  FFF42AB5  09                bra.s   loc_FFF42ABE  ; XREF OUT: 0xFFF42ABE:loc_FFF42ABE
loc_FFF42AB6:
  ; XREF IN: 0xFFF42AB2(Code_Near_Jump)
  FFF42AB6  FB5211890000      mov.l   #byte_8911, r5  ; XREF OUT: 0x00008911:byte_8911
  FFF42ABC  5857              movu.b  [r5], r7
loc_FFF42ABE:
  ; XREF IN: 0xFFF42AB5(Code_Near_Jump)
  FFF42ABE  FB5255CCF9FF      mov.l   #unk_FFF9CC55, r5  ; XREF OUT: 0xFFF9CC55:unk_FFF9CC55
  FFF42AC4  FEC756            movu.b  [r7, r5], r6
loc_FFF42AC7:
  ; XREF IN: 0xFFF42A83(Code_Near_Jump), 0xFFF42A9B(Code_Near_Jump), 0xFFF42AA8(Code_Near_Jump)
  FFF42AC7  EF62              mov.l   r6, r2
  FFF42AC9  6126              cmp     #2, r6
  FFF42ACB  2944              blt.b   loc_FFF42B0F  ; XREF OUT: 0xFFF42B0F:loc_FFF42B0F
loc_FFF42ACD:
  ; XREF IN: 0xFFF42A97(Code_Near_Jump)
  FFF42ACD  392BFB            bsr.w   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF42AD0  6101              cmp     #0, r1
  FFF42AD2  2114              bne.b   loc_FFF42AE6  ; XREF OUT: 0xFFF42AE6:loc_FFF42AE6
  FFF42AD4  FB4295DA0000      mov.l   #byte_DA95, r4  ; XREF OUT: 0x0000DA95:byte_DA95
  FFF42ADA  5845              movu.b  [r4], r5
  FFF42ADC  6115              cmp     #1, r5
  FFF42ADE  18                bne.s   loc_FFF42AE6  ; XREF OUT: 0xFFF42AE6:loc_FFF42AE6
  FFF42ADF  6137              cmp     #3, r7
  FFF42AE1  1D                bne.s   loc_FFF42AE6  ; XREF OUT: 0xFFF42AE6:loc_FFF42AE6
loc_FFF42AE2:
  ; XREF IN: 0xFFF42AA6(Code_Near_Jump)
  FFF42AE2  6616              mov.l   #1, r6
  FFF42AE4  2E2F              bra.b   loc_FFF42B13  ; XREF OUT: 0xFFF42B13:loc_FFF42B13
loc_FFF42AE6:
  ; XREF IN: 0xFFF42AD2(Code_Near_Jump), 0xFFF42ADE(Code_Near_Jump), 0xFFF42AE1(Code_Near_Jump)
  FFF42AE6  75443F            mov.l   #3Fh, r4 ; '?'
  FFF42AE9  EF62              mov.l   r6, r2
  FFF42AEB  6136              cmp     #3, r6
  FFF42AED  1C                bne.s   loc_FFF42AF1  ; XREF OUT: 0xFFF42AF1:loc_FFF42AF1
  FFF42AEE  75447D            mov.l   #7Dh, r4 ; '}'
loc_FFF42AF1:
  ; XREF IN: 0xFFF42AED(Code_Near_Jump)
  FFF42AF1  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF42AF7  453408            cmp     8[r3], r4
  FFF42AFA  2A15              bgt.b   loc_FFF42B0F  ; XREF OUT: 0xFFF42B0F:loc_FFF42B0F
  FFF42AFC  FB5294DA0000      mov.l   #byte_DA94, r5  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF42B02  F457              btst    #7, [r5].b
  FFF42B04  FCDB52            scgeu.l r5
  FFF42B07  FD74D501          xor     #1, r5
  FFF42B0B  EF56              mov.l   r5, r6
  FFF42B0D  EF52              mov.l   r5, r2
loc_FFF42B0F:
  ; XREF IN: 0xFFF42ACB(Code_Near_Jump), 0xFFF42AFA(Code_Near_Jump)
  FFF42B0F  6112              cmp     #1, r2
  FFF42B11  2A28              bgt.b   loc_FFF42B39  ; XREF OUT: 0xFFF42B39:loc_FFF42B39
loc_FFF42B13:
  ; XREF IN: 0xFFF42A7A(Code_Near_Jump), 0xFFF42AE4(Code_Near_Jump)
  FFF42B13  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF42B19  FB3294DA0000      mov.l   #byte_DA94, r3  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF42B1F  3C5800            mov.b   #0, 8[r5]
  FFF42B22  F437              btst    #7, [r3].b
  FFF42B24  FCDB42            scgeu.l r4
  FFF42B27  FC3746            xor     r4, r6
  FFF42B2A  200F              beq.b   loc_FFF42B39  ; XREF OUT: 0xFFF42B39:loc_FFF42B39
  FFF42B2C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF42B32  F054              bset    #4, [r5].b
  FFF42B34  7C04              btst    #0, r4
  FFF42B36  FCFC33            bmltu   #7, [r3].b
loc_FFF42B39:
  ; XREF IN: 0xFFF42B11(Code_Near_Jump), 0xFFF42B2A(Code_Near_Jump)
  FFF42B39  FB4295DA0000      mov.l   #byte_DA95, r4  ; XREF OUT: 0x0000DA95:byte_DA95
  FFF42B3F  C347              mov.b   r7, [r4]
  FFF42B41  3F6702            rtsd    #8, r6-r7
