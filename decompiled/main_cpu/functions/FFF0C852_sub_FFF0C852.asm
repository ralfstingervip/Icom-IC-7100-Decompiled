; ============================================================================
; Function: sub_FFF0C852
; Address:  0xFFF0C852 - 0xFFF0C933 (size=225 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C9F5 (sub_FFF0C9C9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C7BE (sub_FFF0C7BE) [Code_Near_Call]
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
;   -> 0xFFF0C816 (sub_FFF0C816) [Code_Near_Call]
; ============================================================================

sub_FFF0C852:
  ; XREF IN: 0xFFF0C9F5(Code_Near_Call)
  FFF0C852  6E67              pushm   r6-r7
  FFF0C854  FBF2CC8A0000      mov.l   #byte_8ACC, r15  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C85A  59F403            movu.b  3[r15], r4
  FFF0C85D  59F501            movu.b  1[r15], r5
  FFF0C860  EF42              mov.l   r4, r2
  FFF0C862  64F2              and     #0Fh, r2
  FFF0C864  7555EE            cmp     #-12h, r5
  FFF0C867  FCDB61            scne.l  r6
  FFF0C86A  7554E0            cmp     #-20h, r4
  FFF0C86D  2307              bltu.b  loc_FFF0C874  ; XREF OUT: 0xFFF0C874:loc_FFF0C874
  FFF0C86F  7554E8            cmp     #-18h, r4
  FFF0C872  2504              bleu.b  loc_FFF0C876  ; XREF OUT: 0xFFF0C876:loc_FFF0C876
loc_FFF0C874:
  ; XREF IN: 0xFFF0C86D(Code_Near_Jump)
  FFF0C874  6616              mov.l   #1, r6
loc_FFF0C876:
  ; XREF IN: 0xFFF0C872(Code_Near_Jump)
  FFF0C876  FB12F8030000      mov.l   #byte_3F8, r1  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0C87C  FB424B82F9FF      mov.l   #(aIcomInc_0+9), r4; "\t\t"  ; XREF OUT: 0xFFF9824B
  FFF0C882  FDC125            shll    #1, r2, r5
  FFF0C885  EC13              mov.l   [r1], r3
  FFF0C887  4B54              add     r5, r4
  FFF0C889  4443              cmp     [r4], r3
  FFF0C88B  2804              bge.b   loc_FFF0C88F  ; XREF OUT: 0xFFF0C88F:loc_FFF0C88F
  FFF0C88D  6616              mov.l   #1, r6
loc_FFF0C88F:
  ; XREF IN: 0xFFF0C88B(Code_Near_Jump)
  FFF0C88F  454301            cmp     1[r4], r3
  FFF0C892  2B04              ble.b   loc_FFF0C896  ; XREF OUT: 0xFFF0C896:loc_FFF0C896
  FFF0C894  6616              mov.l   #1, r6
loc_FFF0C896:
  ; XREF IN: 0xFFF0C892(Code_Near_Jump)
  FFF0C896  FB725D82F9FF      mov.l   #unk_FFF9825D, r7  ; XREF OUT: 0xFFF9825D:unk_FFF9825D
  FFF0C89C  4B27              add     r2, r7
  FFF0C89E  F477              btst    #7, [r7].b
  FFF0C8A0  200F              beq.b   loc_FFF0C8AF  ; XREF OUT: 0xFFF0C8AF:loc_FFF0C8AF
  FFF0C8A2  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C8A8  5835              movu.b  [r3], r5
  FFF0C8AA  6125              cmp     #2, r5
  FFF0C8AC  13                beq.s   loc_FFF0C8AF  ; XREF OUT: 0xFFF0C8AF:loc_FFF0C8AF
  FFF0C8AD  6616              mov.l   #1, r6
loc_FFF0C8AF:
  ; XREF IN: 0xFFF0C8A0(Code_Near_Jump), 0xFFF0C8AC(Code_Near_Jump)
  FFF0C8AF  F476              btst    #6, [r7].b
  FFF0C8B1  200F              beq.b   loc_FFF0C8C0  ; XREF OUT: 0xFFF0C8C0:loc_FFF0C8C0
  FFF0C8B3  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C8B9  5835              movu.b  [r3], r5
  FFF0C8BB  6125              cmp     #2, r5
  FFF0C8BD  1B                bne.s   loc_FFF0C8C0  ; XREF OUT: 0xFFF0C8C0:loc_FFF0C8C0
  FFF0C8BE  6616              mov.l   #1, r6
loc_FFF0C8C0:
  ; XREF IN: 0xFFF0C8B1(Code_Near_Jump), 0xFFF0C8BD(Code_Near_Jump)
  FFF0C8C0  F475              btst    #5, [r7].b
  FFF0C8C2  2011              beq.b   loc_FFF0C8D3  ; XREF OUT: 0xFFF0C8D3:loc_FFF0C8D3
  FFF0C8C4  59F502            movu.b  2[r15], r5
  FFF0C8C7  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C8CD  45350D            cmp     0Dh[r3], r5
  FFF0C8D0  13                beq.s   loc_FFF0C8D3  ; XREF OUT: 0xFFF0C8D3:loc_FFF0C8D3
  FFF0C8D1  6616              mov.l   #1, r6
loc_FFF0C8D3:
  ; XREF IN: 0xFFF0C8C2(Code_Near_Jump), 0xFFF0C8D0(Code_Near_Jump)
  FFF0C8D3  F474              btst    #4, [r7].b
  FFF0C8D5  11                beq.s   loc_FFF0C8DE  ; XREF OUT: 0xFFF0C8DE:loc_FFF0C8DE
  FFF0C8D6  39E8FE            bsr.w   sub_FFF0C7BE  ; XREF OUT: 0xFFF0C7BE:sub_FFF0C7BE
  FFF0C8D9  6101              cmp     #0, r1
  FFF0C8DB  13                beq.s   loc_FFF0C8DE  ; XREF OUT: 0xFFF0C8DE:loc_FFF0C8DE
  FFF0C8DC  6616              mov.l   #1, r6
loc_FFF0C8DE:
  ; XREF IN: 0xFFF0C8D5(Code_Near_Jump), 0xFFF0C8DB(Code_Near_Jump)
  FFF0C8DE  F473              btst    #3, [r7].b
  FFF0C8E0  2011              beq.b   loc_FFF0C8F1  ; XREF OUT: 0xFFF0C8F1:loc_FFF0C8F1
  FFF0C8E2  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C8E8  F55211            btst    #2, 11h[r5].b
  FFF0C8EB  FCDB52            scgeu.l r5
  FFF0C8EE  13                beq.s   loc_FFF0C8F1  ; XREF OUT: 0xFFF0C8F1:loc_FFF0C8F1
  FFF0C8EF  6616              mov.l   #1, r6
loc_FFF0C8F1:
  ; XREF IN: 0xFFF0C8E0(Code_Near_Jump), 0xFFF0C8EE(Code_Near_Jump)
  FFF0C8F1  F472              btst    #2, [r7].b
  FFF0C8F3  200F              beq.b   loc_FFF0C902  ; XREF OUT: 0xFFF0C902:loc_FFF0C902
  FFF0C8F5  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C8FB  5835              movu.b  [r3], r5
  FFF0C8FD  6155              cmp     #5, r5
  FFF0C8FF  1B                bne.s   loc_FFF0C902  ; XREF OUT: 0xFFF0C902:loc_FFF0C902
  FFF0C900  6616              mov.l   #1, r6
loc_FFF0C902:
  ; XREF IN: 0xFFF0C8F3(Code_Near_Jump), 0xFFF0C8FF(Code_Near_Jump)
  FFF0C902  F471              btst    #1, [r7].b
  FFF0C904  11                beq.s   loc_FFF0C90D  ; XREF OUT: 0xFFF0C90D:loc_FFF0C90D
  FFF0C905  05C5C305          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF0C909  6101              cmp     #0, r1
  FFF0C90B  211C              bne.b   loc_FFF0C927  ; XREF OUT: 0xFFF0C927:loc_FFF0C927
loc_FFF0C90D:
  ; XREF IN: 0xFFF0C904(Code_Near_Jump)
  FFF0C90D  6116              cmp     #1, r6
  FFF0C90F  2018              beq.b   loc_FFF0C927  ; XREF OUT: 0xFFF0C927:loc_FFF0C927
  FFF0C911  FBF2CC8A0000      mov.l   #byte_8ACC, r15  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C917  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C91D  C5F3020D          mov.b   2[r15], 0Dh[r3]
  FFF0C921  39F5FE            bsr.w   sub_FFF0C816  ; XREF OUT: 0xFFF0C816:sub_FFF0C816
  FFF0C924  3F6702            rtsd    #8, r6-r7
loc_FFF0C927:
  ; XREF IN: 0xFFF0C90B(Code_Near_Jump), 0xFFF0C90F(Code_Near_Jump)
  FFF0C927  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C92D  F15711            bset    #7, 11h[r5].b
  FFF0C930  3F6702            rtsd    #8, r6-r7
