; ============================================================================
; Function: sub_FFF056C2
; Address:  0xFFF056C2 - 0xFFF057C0 (size=254 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EE72 (sub_FFF3EDF6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF054C2 (sub_FFF054C2) [Code_Near_Call]
;   -> 0xFFF05691 (sub_FFF05691) [Code_Near_Call]
; ============================================================================

sub_FFF056C2:
  ; XREF IN: 0xFFF3EE72(Code_Near_Call)
  FFF056C2  6E69              pushm   r6-r9
  FFF056C4  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF056CA  5845              movu.b  [r4], r5
  FFF056CC  6105              cmp     #0, r5
  FFF056CE  3BEF00            bne.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
  FFF056D1  FB821AAF0000      mov.l   #byte_AF1A, r8  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF056D7  F58002            btst    #0, 2[r8].b
  FFF056DA  3AE300            beq.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
  FFF056DD  FB92C6C20000      mov.l   #byte_C2C6, r9  ; XREF OUT: 0x0000C2C6:byte_C2C6
  FFF056E3  5895              movu.b  [r9], r5
  FFF056E5  6105              cmp     #0, r5
  FFF056E7  3AD600            beq.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
  FFF056EA  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF056F0  F456              btst    #6, [r5].b
  FFF056F2  3BCB00            bne.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
  FFF056F5  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF056FB  59F404            movu.b  4[r15], r4
  FFF056FE  64F4              and     #0Fh, r4
  FFF05700  6184              cmp     #8, r4
  FFF05702  210D              bne.b   loc_FFF0570F  ; XREF OUT: 0xFFF0570F:loc_FFF0570F
  FFF05704  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0570A  F457              btst    #7, [r5].b
  FFF0570C  3BB100            bne.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
loc_FFF0570F:
  ; XREF IN: 0xFFF05702(Code_Near_Jump)
  FFF0570F  6174              cmp     #7, r4
  FFF05711  16                beq.s   loc_FFF05717  ; XREF OUT: 0xFFF05717:loc_FFF05717
  FFF05712  6184              cmp     #8, r4
  FFF05714  3BA900            bne.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
loc_FFF05717:
  ; XREF IN: 0xFFF05711(Code_Near_Jump)
  FFF05717  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0571D  5A45B105          movu.b  5B1h[r4], r5
  FFF05721  6105              cmp     #0, r5
  FFF05723  3B9A00            bne.w   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
  FFF05726  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0572C  EC51              mov.l   [r5], r1
  FFF0572E  EF17              mov.l   r1, r7
  FFF05730  3992FD            bsr.w   sub_FFF054C2  ; XREF OUT: 0xFFF054C2:sub_FFF054C2
  FFF05733  EF16              mov.l   r1, r6
  FFF05735  395CFF            bsr.w   sub_FFF05691  ; XREF OUT: 0xFFF05691:sub_FFF05691
  FFF05738  6101              cmp     #0, r1
  FFF0573A  210E              bne.b   loc_FFF05748  ; XREF OUT: 0xFFF05748:loc_FFF05748
  FFF0573C  FB42BE890000      mov.l   #byte_89BE, r4  ; XREF OUT: 0x000089BE:byte_89BE
  FFF05742  5845              movu.b  [r4], r5
  FFF05744  6105              cmp     #0, r5
  FFF05746  2077              beq.b   loc_FFF057BD  ; XREF OUT: 0xFFF057BD:loc_FFF057BD
loc_FFF05748:
  ; XREF IN: 0xFFF0573A(Code_Near_Jump)
  FFF05748  EF65              mov.l   r6, r5
  FFF0574A  FB4252890000      mov.l   #byte_8952, r4  ; XREF OUT: 0x00008952:byte_8952
  FFF05750  75151B            mul     #1Bh, r5
  FFF05753  4B54              add     r5, r4
  FFF05755  6601              mov.l   #0, r1
  FFF05757  6632              mov.l   #3, r2
loc_FFF05759:
  ; XREF IN: 0xFFF05770(Code_Near_Jump)
  FFF05759  714501            add     #1, r4, r5
  FFF0575C  068457            cmp     [r5].l, r7
  FFF0575F  230D              bltu.b  loc_FFF0576C  ; XREF OUT: 0xFFF0576C:loc_FFF0576C
  FFF05761  714305            add     #5, r4, r3
  FFF05764  068437            cmp     [r3].l, r7
  FFF05767  2405              bgtu.b  loc_FFF0576C  ; XREF OUT: 0xFFF0576C:loc_FFF0576C
  FFF05769  5841              movu.b  [r4], r1
  FFF0576B  0F                bra.s   loc_FFF05772  ; XREF OUT: 0xFFF05772:loc_FFF05772
loc_FFF0576C:
  ; XREF IN: 0xFFF0575F(Code_Near_Jump), 0xFFF05767(Code_Near_Jump)
  FFF0576C  6294              add     #9, r4
  FFF0576E  6012              sub     #1, r2
  FFF05770  21E9              bne.b   loc_FFF05759  ; XREF OUT: 0xFFF05759:loc_FFF05759
loc_FFF05772:
  ; XREF IN: 0xFFF0576B(Code_Near_Jump)
  FFF05772  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF05778  59F205            movu.b  5[r15], r2
  FFF0577B  5895              movu.b  [r9], r5
  FFF0577D  FDD923            shll    #19h, r2, r3
  FFF05780  69E3              shlr    #1Eh, r3
  FFF05782  6101              cmp     #0, r1
  FFF05784  2112              bne.b   loc_FFF05796  ; XREF OUT: 0xFFF05796:loc_FFF05796
  FFF05786  6125              cmp     #2, r5
  FFF05788  16                beq.s   loc_FFF0578E  ; XREF OUT: 0xFFF0578E:loc_FFF0578E
  FFF05789  F58703            btst    #7, 3[r8].b
  FFF0578C  2016              beq.b   loc_FFF057A2  ; XREF OUT: 0xFFF057A2:loc_FFF057A2
loc_FFF0578E:
  ; XREF IN: 0xFFF05788(Code_Near_Jump)
  FFF0578E  5B33              movu.b  r3, r3
  FFF05790  6113              cmp     #1, r3
  FFF05792  200E              beq.b   loc_FFF057A0  ; XREF OUT: 0xFFF057A0:loc_FFF057A0
  FFF05794  2E0E              bra.b   loc_FFF057A2  ; XREF OUT: 0xFFF057A2:loc_FFF057A2
loc_FFF05796:
  ; XREF IN: 0xFFF05784(Code_Near_Jump)
  FFF05796  6115              cmp     #1, r5
  FFF05798  1D                bne.s   loc_FFF0579D  ; XREF OUT: 0xFFF0579D:loc_FFF0579D
  FFF05799  F58703            btst    #7, 3[r8].b
  FFF0579C  14                beq.s   loc_FFF057A0  ; XREF OUT: 0xFFF057A0:loc_FFF057A0
loc_FFF0579D:
  ; XREF IN: 0xFFF05798(Code_Near_Jump)
  FFF0579D  6613              mov.l   #1, r3
  FFF0579F  0B                bra.s   loc_FFF057A2  ; XREF OUT: 0xFFF057A2:loc_FFF057A2
loc_FFF057A0:
  ; XREF IN: 0xFFF05792(Code_Near_Jump), 0xFFF0579C(Code_Near_Jump)
  FFF057A0  6603              mov.l   #0, r3
loc_FFF057A2:
  ; XREF IN: 0xFFF0578C(Code_Near_Jump), 0xFFF05794(Code_Near_Jump), 0xFFF0579F(Code_Near_Jump)
  FFF057A2  6431              and     #3, r1
  FFF057A4  7622F900          and     #0F9h, r2
  FFF057A8  FDC114            shll    #1, r1, r4
  FFF057AB  5724              or      r2, r4
  FFF057AD  6433              and     #3, r3
  FFF057AF  76249F00          and     #9Fh, r4
  FFF057B3  6C53              shll    #5, r3
  FFF057B5  5734              or      r3, r4
  FFF057B7  C7F405            mov.b   r4, 5[r15]
  FFF057BA  3F6904            rtsd    #10h, r6-r9
loc_FFF057BD:
  ; XREF IN: 0xFFF056CE(Code_Near_Jump), 0xFFF056DA(Code_Near_Jump), 0xFFF056E7(Code_Near_Jump), 0xFFF056F2(Code_Near_Jump), 0xFFF0570C(Code_Near_Jump), 0xFFF05714(Code_Near_Jump), 0xFFF05723(Code_Near_Jump), 0xFFF05746(Code_Near_Jump)
  FFF057BD  3F6904            rtsd    #10h, r6-r9
