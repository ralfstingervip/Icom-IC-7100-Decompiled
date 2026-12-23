; ============================================================================
; Function: sub_FFF3D613
; Address:  0xFFF3D613 - 0xFFF3D6F5 (size=226 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D6F5 (sub_FFF3D6F5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3DA5F (sub_FFF3DA5F) [Code_Near_Call]
;   -> 0xFFF4498E (sub_FFF4498E) [Code_Near_Call]
;   -> 0xFFF3D58B (sub_FFF3D58B) [Code_Near_Call]
;   -> 0xFFF3D47B (sub_FFF3D47B) [Code_Near_Call]
; ============================================================================

sub_FFF3D613:
  ; XREF IN: 0xFFF3D6F5(Code_Near_Call)
  FFF3D613  6E67              pushm   r6-r7
  FFF3D615  394A04            bsr.w   sub_FFF3DA5F  ; XREF OUT: 0xFFF3DA5F:sub_FFF3DA5F
  FFF3D618  6101              cmp     #0, r1
  FFF3D61A  2050              beq.b   loc_FFF3D66A  ; XREF OUT: 0xFFF3D66A:loc_FFF3D66A
  FFF3D61C  FB722FD90000      mov.l   #byte_D92F, r7  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D622  B37D              movu.b  0Dh[r7], r5
  FFF3D624  6105              cmp     #0, r5
  FFF3D626  2044              beq.b   loc_FFF3D66A  ; XREF OUT: 0xFFF3D66A:loc_FFF3D66A
  FFF3D628  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF3D62E  F457              btst    #7, [r5].b
  FFF3D630  2013              beq.b   loc_FFF3D643  ; XREF OUT: 0xFFF3D643:loc_FFF3D643
  FFF3D632  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF3D638  5845              movu.b  [r4], r5
  FFF3D63A  6475              and     #7, r5
  FFF3D63C  6115              cmp     #1, r5
  FFF3D63E  15                beq.s   loc_FFF3D643  ; XREF OUT: 0xFFF3D643:loc_FFF3D643
  FFF3D63F  6125              cmp     #2, r5
  FFF3D641  210E              bne.b   loc_FFF3D64F  ; XREF OUT: 0xFFF3D64F:loc_FFF3D64F
loc_FFF3D643:
  ; XREF IN: 0xFFF3D630(Code_Near_Jump), 0xFFF3D63E(Code_Near_Jump)
  FFF3D643  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF3D649  5845              movu.b  [r4], r5
  FFF3D64B  6115              cmp     #1, r5
  FFF3D64D  211D              bne.b   loc_FFF3D66A  ; XREF OUT: 0xFFF3D66A:loc_FFF3D66A
loc_FFF3D64F:
  ; XREF IN: 0xFFF3D641(Code_Near_Jump)
  FFF3D64F  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D655  B0C5              movu.b  2[r4], r5
  FFF3D657  6105              cmp     #0, r5
  FFF3D659  2011              beq.b   loc_FFF3D66A  ; XREF OUT: 0xFFF3D66A:loc_FFF3D66A
  FFF3D65B  6605              mov.l   #0, r5
  FFF3D65D  80C5              mov.b   r5, 2[r4]
  FFF3D65F  80FD              mov.b   r5, 3[r7]
  FFF3D661  8175              mov.b   r5, 4[r7]
  FFF3D663  837D              mov.b   r5, 0Dh[r7]
  FFF3D665  83F5              mov.b   r5, 0Eh[r7]
  FFF3D667  C7452A            mov.b   r5, 2Ah[r4]
loc_FFF3D66A:
  ; XREF IN: 0xFFF3D61A(Code_Near_Jump), 0xFFF3D626(Code_Near_Jump), 0xFFF3D64D(Code_Near_Jump), 0xFFF3D659(Code_Near_Jump)
  FFF3D66A  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF3D670  F456              btst    #6, [r5].b
  FFF3D672  FCDB52            scgeu.l r5
  FFF3D675  EF56              mov.l   r5, r6
  FFF3D677  05177300          bsr.a   sub_FFF4498E  ; XREF OUT: 0xFFF4498E:sub_FFF4498E
  FFF3D67B  6101              cmp     #0, r1
  FFF3D67D  14                beq.s   loc_FFF3D681  ; XREF OUT: 0xFFF3D681:loc_FFF3D681
  FFF3D67E  6616              mov.l   #1, r6
  FFF3D680  0D                bra.s   loc_FFF3D685  ; XREF OUT: 0xFFF3D685:loc_FFF3D685
loc_FFF3D681:
  ; XREF IN: 0xFFF3D67D(Code_Near_Jump)
  FFF3D681  6106              cmp     #0, r6
  FFF3D683  2016              beq.b   loc_FFF3D699  ; XREF OUT: 0xFFF3D699:loc_FFF3D699
loc_FFF3D685:
  ; XREF IN: 0xFFF3D680(Code_Near_Jump)
  FFF3D685  FB722FD90000      mov.l   #byte_D92F, r7  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D68B  5875              movu.b  [r7], r5
  FFF3D68D  6105              cmp     #0, r5
  FFF3D68F  1A                bne.s   loc_FFF3D699  ; XREF OUT: 0xFFF3D699:loc_FFF3D699
  FFF3D690  FB4275DA0000      mov.l   #byte_DA75, r4  ; XREF OUT: 0x0000DA75:byte_DA75
  FFF3D696  F84419            mov.b   #19h, [r4]
loc_FFF3D699:
  ; XREF IN: 0xFFF3D683(Code_Near_Jump), 0xFFF3D68F(Code_Near_Jump)
  FFF3D699  FB722FD90000      mov.l   #byte_D92F, r7  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D69F  C376              mov.b   r6, [r7]
  FFF3D6A1  39EAFE            bsr.w   sub_FFF3D58B  ; XREF OUT: 0xFFF3D58B:sub_FFF3D58B
  FFF3D6A4  B0FD              movu.b  3[r7], r5
  FFF3D6A6  6603              mov.l   #0, r3
  FFF3D6A8  6105              cmp     #0, r5
  FFF3D6AA  2016              beq.b   loc_FFF3D6C0  ; XREF OUT: 0xFFF3D6C0:loc_FFF3D6C0
  FFF3D6AC  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3D6B2  B545              movu.b  14h[r4], r5
  FFF3D6B4  755564            cmp     #64h, r5 ; 'd'
  FFF3D6B7  2909              blt.b   loc_FFF3D6C0  ; XREF OUT: 0xFFF3D6C0:loc_FFF3D6C0
  FFF3D6B9  6613              mov.l   #1, r3
  FFF3D6BB  837B              mov.b   r3, 0Dh[r7]
  FFF3D6BD  3C7300            mov.b   #0, 3[r7]
loc_FFF3D6C0:
  ; XREF IN: 0xFFF3D6AA(Code_Near_Jump), 0xFFF3D6B7(Code_Near_Jump)
  FFF3D6C0  B175              movu.b  4[r7], r5
  FFF3D6C2  6105              cmp     #0, r5
  FFF3D6C4  2016              beq.b   loc_FFF3D6DA  ; XREF OUT: 0xFFF3D6DA:loc_FFF3D6DA
  FFF3D6C6  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3D6CC  B545              movu.b  14h[r4], r5
  FFF3D6CE  755564            cmp     #64h, r5 ; 'd'
  FFF3D6D1  2909              blt.b   loc_FFF3D6DA  ; XREF OUT: 0xFFF3D6DA:loc_FFF3D6DA
  FFF3D6D3  6613              mov.l   #1, r3
  FFF3D6D5  83F3              mov.b   r3, 0Eh[r7]
  FFF3D6D7  3C7400            mov.b   #0, 4[r7]
loc_FFF3D6DA:
  ; XREF IN: 0xFFF3D6C4(Code_Near_Jump), 0xFFF3D6D1(Code_Near_Jump)
  FFF3D6DA  6103              cmp     #0, r3
  FFF3D6DC  2016              beq.b   loc_FFF3D6F2  ; XREF OUT: 0xFFF3D6F2:loc_FFF3D6F2
  FFF3D6DE  FB1234D90000      mov.l   #byte_D934, r1  ; XREF OUT: 0x0000D934:byte_D934
  FFF3D6E4  6682              mov.l   #8, r2
  FFF3D6E6  3995FD            bsr.w   sub_FFF3D47B  ; XREF OUT: 0xFFF3D47B:sub_FFF3D47B
  FFF3D6E9  6101              cmp     #0, r1
  FFF3D6EB  1F                bne.s   loc_FFF3D6F2  ; XREF OUT: 0xFFF3D6F2:loc_FFF3D6F2
  FFF3D6EC  6605              mov.l   #0, r5
  FFF3D6EE  837D              mov.b   r5, 0Dh[r7]
  FFF3D6F0  83F5              mov.b   r5, 0Eh[r7]
loc_FFF3D6F2:
  ; XREF IN: 0xFFF3D6DC(Code_Near_Jump), 0xFFF3D6EB(Code_Near_Jump)
  FFF3D6F2  3F6702            rtsd    #8, r6-r7
