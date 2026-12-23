; ============================================================================
; Function: sub_FFF14717
; Address:  0xFFF14717 - 0xFFF14968 (size=593 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF161AA (sub_FFF1612A) [Code_Near_Call]
;   <- 0xFFF161F9 (sub_FFF161C6) [Code_Near_Call]
;   <- 0xFFF1636E (sub_FFF1632A) [Code_Near_Call]
;   <- 0xFFF16569 (sub_FFF1653F) [Code_Near_Call]
;   <- 0xFFF165DC (sub_FFF16573) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF15C3E (sub_FFF15C3E) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF98672: ' !"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'
;   0xFFF9869C: ' !"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'
;   0xFFF986CE: '/?^.,@*'
;   0xFFF986BE: '!$&?"\'-/.,:;()\r'
; ============================================================================

sub_FFF14717:
  ; XREF IN: 0xFFF161AA(Code_Near_Call), 0xFFF161F9(Code_Near_Call), 0xFFF1636E(Code_Near_Call), 0xFFF16569(Code_Near_Call), 0xFFF165DC(Code_Near_Call)
  FFF14717  6E6B              pushm   r6-r11
  FFF14719  FBB250050000      mov.l   #byte_550, r11  ; XREF OUT: 0x00000550:byte_550
  FFF1471F  754A14            mov.l   #14h, r10
  FFF14722  FB621DA80000      mov.l   #byte_A81D, r6  ; XREF OUT: 0x0000A81D:byte_A81D
  FFF14728  59B999            movu.b  99h[r11], r9
  FFF1472B  EFA8              mov.l   r10, r8
  FFF1472D  EF67              mov.l   r6, r7
loc_FFF1472F:
  ; XREF IN: 0xFFF1473F(Code_Near_Jump)
  FFF1472F  EF71              mov.l   r7, r1
  FFF14731  6623              mov.l   #2, r3
  FFF14733  754220            mov.l   #20h, r2 ; ' '
  FFF14736  7F88              sstr.b
  FFF14738  3C7200            mov.b   #0, 2[r7]
  FFF1473B  6237              add     #3, r7
  FFF1473D  6018              sub     #1, r8
  FFF1473F  21F0              bne.b   loc_FFF1472F  ; XREF OUT: 0xFFF1472F:loc_FFF1472F
  FFF14741  75595D            cmp     #5Dh, r9 ; ']'
  FFF14744  2B05              ble.b   loc_FFF14749  ; XREF OUT: 0xFFF14749:loc_FFF14749
  FFF14746  388800            bra.w   loc_FFF147CE  ; XREF OUT: 0xFFF147CE:loc_FFF147CE
loc_FFF14749:
  ; XREF IN: 0xFFF14744(Code_Near_Jump)
  FFF14749  FBF21CE5F7FF      mov.l   #unk_FFF7E51C, r15  ; XREF OUT: 0xFFF7E51C:unk_FFF7E51C
  FFF1474F  6C49              shll    #4, r9
  FFF14751  59B49C            movu.b  9Ch[r11], r4
  FFF14754  4B9F              add     r9, r15
  FFF14756  71F80C            add     #0Ch, r15, r8
  FFF14759  6104              cmp     #0, r4
  FFF1475B  2148              bne.b   loc_FFF147A3  ; XREF OUT: 0xFFF147A3:loc_FFF147A3
  FFF1475D  EDF101            mov.l   4[r15], r1
  FFF14760  6602              mov.l   #0, r2
  FFF14762  716702            add     #2, r6, r7
  FFF14765  2E14              bra.b   loc_FFF14779  ; XREF OUT: 0xFFF14779:loc_FFF14779
loc_FFF14767:
  ; XREF IN: 0xFFF1477D(Code_Near_Jump)
  FFF14767  EF23              mov.l   r2, r3
  FFF14769  6333              mul     #3, r3
  FFF1476B  FF2563            add     r6, r3, r5
  FFF1476E  D015              mov.w   [r1], [r5]
  FFF14770  6625              mov.l   #2, r5
  FFF14772  FE0375            mov.b   r5, [r3, r7]
  FFF14775  6221              add     #2, r1
  FFF14777  6212              add     #1, r2
loc_FFF14779:
  ; XREF IN: 0xFFF14765(Code_Near_Jump)
  FFF14779  5B22              movu.b  r2, r2
  FFF1477B  44F2              cmp     [r15], r2
  FFF1477D  29EA              blt.b   loc_FFF14767  ; XREF OUT: 0xFFF14767:loc_FFF14767
  FFF1477F  6603              mov.l   #0, r3
  FFF14781  66F1              mov.l   #0Fh, r1
  FFF14783  71620F            add     #0Fh, r6, r2
loc_FFF14786:
  ; XREF IN: 0xFFF1479E(Code_Near_Jump)
  FFF14786  EC84              mov.l   [r8], r4
  FFF14788  5F33              movu.w  r3, r3
  FFF1478A  4B34              add     r3, r4
  FFF1478C  5845              movu.b  [r4], r5
  FFF1478E  6105              cmp     #0, r5
  FFF14790  3AD501            beq.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF14793  D042              mov.w   [r4], [r2]
  FFF14795  3C2202            mov.b   #2, 2[r2]
  FFF14798  6223              add     #2, r3
  FFF1479A  6232              add     #3, r2
  FFF1479C  6011              sub     #1, r1
  FFF1479E  21E8              bne.b   loc_FFF14786  ; XREF OUT: 0xFFF14786:loc_FFF14786
  FFF147A0  38C501            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF147A3:
  ; XREF IN: 0xFFF1475B(Code_Near_Jump)
  FFF147A3  EF45              mov.l   r4, r5
  FFF147A5  751514            mul     #14h, r5
  FFF147A8  7153FB            add     #-5, r5, r3
  FFF147AB  6C13              shll    #1, r3
  FFF147AD  EFA1              mov.l   r10, r1
  FFF147AF  EF62              mov.l   r6, r2
loc_FFF147B1:
  ; XREF IN: 0xFFF147C9(Code_Near_Jump)
  FFF147B1  EC84              mov.l   [r8], r4
  FFF147B3  5F33              movu.w  r3, r3
  FFF147B5  4B34              add     r3, r4
  FFF147B7  5845              movu.b  [r4], r5
  FFF147B9  6105              cmp     #0, r5
  FFF147BB  3AAA01            beq.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF147BE  D042              mov.w   [r4], [r2]
  FFF147C0  3C2202            mov.b   #2, 2[r2]
  FFF147C3  6223              add     #2, r3
  FFF147C5  6232              add     #3, r2
  FFF147C7  6011              sub     #1, r1
  FFF147C9  21E8              bne.b   loc_FFF147B1  ; XREF OUT: 0xFFF147B1:loc_FFF147B1
  FFF147CB  389A01            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF147CE:
  ; XREF IN: 0xFFF14746(Code_Near_Jump)
  FFF147CE  75595F            cmp     #5Fh, r9 ; '_'
  FFF147D1  3BB300            bne.w   loc_FFF14884  ; XREF OUT: 0xFFF14884:loc_FFF14884
  FFF147D4  59B79C            movu.b  9Ch[r11], r7
  FFF147D7  59B89E            movu.b  9Eh[r11], r8
  FFF147DA  4787              cmp     r8, r7
  FFF147DC  2A29              bgt.b   loc_FFF14805  ; XREF OUT: 0xFFF14805:loc_FFF14805
  FFF147DE  EF75              mov.l   r7, r5
  FFF147E0  751514            mul     #14h, r5
  FFF147E3  EF54              mov.l   r5, r4
  FFF147E5  EFA2              mov.l   r10, r2
  FFF147E7  EF63              mov.l   r6, r3
loc_FFF147E9:
  ; XREF IN: 0xFFF14803(Code_Near_Jump)
  FFF147E9  5F44              movu.w  r4, r4
  FFF147EB  FBE27286F9FF      mov.l   #unk_FFF98672, r14  ; XREF OUT: 0xFFF98672:unk_FFF98672
  FFF147F1  FEC4E5            movu.b  [r4, r14], r5
  FFF147F4  6105              cmp     #0, r5
  FFF147F6  200F              beq.b   loc_FFF14805  ; XREF OUT: 0xFFF14805:loc_FFF14805
  FFF147F8  C335              mov.b   r5, [r3]
  FFF147FA  3C3201            mov.b   #1, 2[r3]
  FFF147FD  6214              add     #1, r4
  FFF147FF  6233              add     #3, r3
  FFF14801  6012              sub     #1, r2
  FFF14803  21E6              bne.b   loc_FFF147E9  ; XREF OUT: 0xFFF147E9:loc_FFF147E9
loc_FFF14805:
  ; XREF IN: 0xFFF147DC(Code_Near_Jump), 0xFFF147F6(Code_Near_Jump)
  FFF14805  4787              cmp     r8, r7
  FFF14807  213F              bne.b   loc_FFF14846  ; XREF OUT: 0xFFF14846:loc_FFF14846
  FFF14809  6645              mov.l   #4, r5
  FFF1480B  41B59F            sub     9Fh[r11], r5
  FFF1480E  6355              mul     #5, r5
  FFF14810  EF51              mov.l   r5, r1
  FFF14812  660F              mov.l   #0, r15
  FFF14814  716702            add     #2, r6, r7
loc_FFF14817:
  ; XREF IN: 0xFFF14844(Code_Near_Jump)
  FFF14817  5B11              movu.b  r1, r1
  FFF14819  755114            cmp     #14h, r1
  FFF1481C  2305              bltu.b  loc_FFF14821  ; XREF OUT: 0xFFF14821:loc_FFF14821
  FFF1481E  384701            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF14821:
  ; XREF IN: 0xFFF1481C(Code_Near_Jump)
  FFF14821  FB32F786F9FF      mov.l   #unk_FFF986F7, r3  ; XREF OUT: 0xFFF986F7:unk_FFF986F7
  FFF14827  5FFF              movu.w  r15, r15
  FFF14829  4BF3              add     r15, r3
  FFF1482B  5835              movu.b  [r3], r5
  FFF1482D  6105              cmp     #0, r5
  FFF1482F  3A3601            beq.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF14832  EF12              mov.l   r1, r2
  FFF14834  6332              mul     #3, r2
  FFF14836  FF2562            add     r6, r2, r5
  FFF14839  D035              mov.w   [r3], [r5]
  FFF1483B  6625              mov.l   #2, r5
  FFF1483D  FE0275            mov.b   r5, [r2, r7]
  FFF14840  6211              add     #1, r1
  FFF14842  622F              add     #2, r15
  FFF14844  2ED3              bra.b   loc_FFF14817  ; XREF OUT: 0xFFF14817:loc_FFF14817
loc_FFF14846:
  ; XREF IN: 0xFFF14807(Code_Near_Jump)
  FFF14846  4787              cmp     r8, r7
  FFF14848  2A05              bgt.b   loc_FFF1484D  ; XREF OUT: 0xFFF1484D:loc_FFF1484D
  FFF1484A  381B01            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF1484D:
  ; XREF IN: 0xFFF14848(Code_Near_Jump)
  FFF1484D  FF0587            sub     r8, r7, r5
  FFF14850  59B49F            movu.b  9Fh[r11], r4
  FFF14853  6015              sub     #1, r5
  FFF14855  751514            mul     #14h, r5
  FFF14858  6354              mul     #5, r4
  FFF1485A  FF2354            add     r5, r4, r3
  FFF1485D  6C13              shll    #1, r3
  FFF1485F  EFA1              mov.l   r10, r1
  FFF14861  EF62              mov.l   r6, r2
loc_FFF14863:
  ; XREF IN: 0xFFF1487F(Code_Near_Jump)
  FFF14863  FB42F786F9FF      mov.l   #unk_FFF986F7, r4  ; XREF OUT: 0xFFF986F7:unk_FFF986F7
  FFF14869  5F33              movu.w  r3, r3
  FFF1486B  4B34              add     r3, r4
  FFF1486D  5845              movu.b  [r4], r5
  FFF1486F  6105              cmp     #0, r5
  FFF14871  3AF400            beq.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF14874  D042              mov.w   [r4], [r2]
  FFF14876  3C2202            mov.b   #2, 2[r2]
  FFF14879  6223              add     #2, r3
  FFF1487B  6232              add     #3, r2
  FFF1487D  6011              sub     #1, r1
  FFF1487F  21E4              bne.b   loc_FFF14863  ; XREF OUT: 0xFFF14863:loc_FFF14863
  FFF14881  38E400            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF14884:
  ; XREF IN: 0xFFF147D1(Code_Near_Jump)
  FFF14884  75595E            cmp     #5Eh, r9 ; '^'
  FFF14887  212E              bne.b   loc_FFF148B5  ; XREF OUT: 0xFFF148B5:loc_FFF148B5
  FFF14889  59B59C            movu.b  9Ch[r11], r5
  FFF1488C  EFA2              mov.l   r10, r2
  FFF1488E  751514            mul     #14h, r5
  FFF14891  EF54              mov.l   r5, r4
  FFF14893  EF63              mov.l   r6, r3
  FFF14895  FB127286F9FF      mov.l   #unk_FFF98672, r1  ; XREF OUT: 0xFFF98672:unk_FFF98672
loc_FFF1489B:
  ; XREF IN: 0xFFF148B0(Code_Near_Jump)
  FFF1489B  5F44              movu.w  r4, r4
  FFF1489D  FEC415            movu.b  [r4, r1], r5
  FFF148A0  6105              cmp     #0, r5
  FFF148A2  3AC300            beq.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF148A5  C335              mov.b   r5, [r3]
  FFF148A7  3C3201            mov.b   #1, 2[r3]
  FFF148AA  6214              add     #1, r4
  FFF148AC  6233              add     #3, r3
  FFF148AE  6012              sub     #1, r2
  FFF148B0  21EB              bne.b   loc_FFF1489B  ; XREF OUT: 0xFFF1489B:loc_FFF1489B
  FFF148B2  38B300            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF148B5:
  ; XREF IN: 0xFFF14887(Code_Near_Jump)
  FFF148B5  755960            cmp     #60h, r9 ; '`'
  FFF148B8  212E              bne.b   loc_FFF148E6  ; XREF OUT: 0xFFF148E6:loc_FFF148E6
  FFF148BA  59B59C            movu.b  9Ch[r11], r5
  FFF148BD  EFA2              mov.l   r10, r2
  FFF148BF  751514            mul     #14h, r5
  FFF148C2  EF54              mov.l   r5, r4
  FFF148C4  EF63              mov.l   r6, r3
  FFF148C6  FB129C86F9FF      mov.l   #asc_FFF9869C, r1; " !\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~"  ; XREF OUT: 0xFFF9869C:asc_FFF9869C
loc_FFF148CC:
  ; XREF IN: 0xFFF148E1(Code_Near_Jump)
  FFF148CC  5F44              movu.w  r4, r4
  FFF148CE  FEC415            movu.b  [r4, r1], r5
  FFF148D1  6105              cmp     #0, r5
  FFF148D3  3A9200            beq.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF148D6  C335              mov.b   r5, [r3]
  FFF148D8  3C3201            mov.b   #1, 2[r3]
  FFF148DB  6214              add     #1, r4
  FFF148DD  6233              add     #3, r3
  FFF148DF  6012              sub     #1, r2
  FFF148E1  21EB              bne.b   loc_FFF148CC  ; XREF OUT: 0xFFF148CC:loc_FFF148CC
  FFF148E3  388200            bra.w   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
loc_FFF148E6:
  ; XREF IN: 0xFFF148B8(Code_Near_Jump)
  FFF148E6  755962            cmp     #62h, r9 ; 'b'
  FFF148E9  214F              bne.b   loc_FFF14938  ; XREF OUT: 0xFFF14938:loc_FFF14938
  FFF148EB  59B59C            movu.b  9Ch[r11], r5
  FFF148EE  6601              mov.l   #0, r1
  FFF148F0  751514            mul     #14h, r5
  FFF148F3  EF57              mov.l   r5, r7
  FFF148F5  FB5240050000      mov.l   #byte_540, r5  ; XREF OUT: 0x00000540:byte_540
  FFF148FB  B05D              movu.b  1[r5], r5
  FFF148FD  6415              and     #1, r5
  FFF148FF  14                beq.s   loc_FFF14903  ; XREF OUT: 0xFFF14903:loc_FFF14903
  FFF14900  393E13            bsr.w   sub_FFF15C3E  ; XREF OUT: 0xFFF15C3E:sub_FFF15C3E
loc_FFF14903:
  ; XREF IN: 0xFFF148FF(Code_Near_Jump)
  FFF14903  EFA3              mov.l   r10, r3
  FFF14905  EF64              mov.l   r6, r4
  FFF14907  FB22CE86F9FF      mov.l   #asc_FFF986CE, r2; "/?^.,@*"  ; XREF OUT: 0xFFF986CE:asc_FFF986CE
loc_FFF1490D:
  ; XREF IN: 0xFFF14921(Code_Near_Jump)
  FFF1490D  5F77              movu.w  r7, r7
  FFF1490F  FEC725            movu.b  [r7, r2], r5
  FFF14912  6105              cmp     #0, r5
  FFF14914  200F              beq.b   loc_FFF14923  ; XREF OUT: 0xFFF14923:loc_FFF14923
  FFF14916  C345              mov.b   r5, [r4]
  FFF14918  3C4201            mov.b   #1, 2[r4]
  FFF1491B  6217              add     #1, r7
  FFF1491D  6234              add     #3, r4
  FFF1491F  6013              sub     #1, r3
  FFF14921  21EC              bne.b   loc_FFF1490D  ; XREF OUT: 0xFFF1490D:loc_FFF1490D
loc_FFF14923:
  ; XREF IN: 0xFFF14914(Code_Near_Jump)
  FFF14923  6101              cmp     #0, r1
  FFF14925  2140              bne.b   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF14927  5F75              movu.w  r7, r5
  FFF14929  6015              sub     #1, r5
  FFF1492B  6335              mul     #3, r5
  FFF1492D  4B56              add     r5, r6
  FFF1492F  F86420            mov.b   #20h, [r6] ; ' '
  FFF14932  3C6200            mov.b   #0, 2[r6]
  FFF14935  3F6B06            rtsd    #18h, r6-r11
loc_FFF14938:
  ; XREF IN: 0xFFF148E9(Code_Near_Jump)
  FFF14938  755961            cmp     #61h, r9 ; 'a'
  FFF1493B  212A              bne.b   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF1493D  59B59C            movu.b  9Ch[r11], r5
  FFF14940  EFA2              mov.l   r10, r2
  FFF14942  751514            mul     #14h, r5
  FFF14945  EF54              mov.l   r5, r4
  FFF14947  EF63              mov.l   r6, r3
  FFF14949  FB12BE86F9FF      mov.l   #asc_FFF986BE, r1; "!$&?\"'-/.,:;()\r"  ; XREF OUT: 0xFFF986BE:asc_FFF986BE
loc_FFF1494F:
  ; XREF IN: 0xFFF14963(Code_Near_Jump)
  FFF1494F  5F44              movu.w  r4, r4
  FFF14951  FEC415            movu.b  [r4, r1], r5
  FFF14954  6105              cmp     #0, r5
  FFF14956  200F              beq.b   loc_FFF14965  ; XREF OUT: 0xFFF14965:loc_FFF14965
  FFF14958  C335              mov.b   r5, [r3]
  FFF1495A  3C3201            mov.b   #1, 2[r3]
  FFF1495D  6214              add     #1, r4
  FFF1495F  6233              add     #3, r3
  FFF14961  6012              sub     #1, r2
  FFF14963  21EC              bne.b   loc_FFF1494F  ; XREF OUT: 0xFFF1494F:loc_FFF1494F
loc_FFF14965:
  ; XREF IN: 0xFFF14790(Code_Near_Jump), 0xFFF147A0(Code_Near_Jump), 0xFFF147BB(Code_Near_Jump), 0xFFF147CB(Code_Near_Jump), 0xFFF1481E(Code_Near_Jump), 0xFFF1482F(Code_Near_Jump), 0xFFF1484A(Code_Near_Jump), 0xFFF14871(Code_Near_Jump), ... (+8)
  FFF14965  3F6B06            rtsd    #18h, r6-r11
