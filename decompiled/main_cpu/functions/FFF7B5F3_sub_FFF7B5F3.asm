; ============================================================================
; Function: sub_FFF7B5F3
; Address:  0xFFF7B5F3 - 0xFFF7B5FB (size=571 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF5D21A (sub_FFF5D1E4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7CAC7 (sub_FFF7CAC7) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9D546: '         `````                  H'
; ============================================================================

; --- Chunk 0xFFF7B5F3..0xFFF7B5FB ---
sub_FFF7B5F3:
  ; XREF IN: 0xFFF5D21A(Code_Near_Call)
  FFF7B5F3  6602              mov.l   #0, r2
  FFF7B5F5  66A3              mov.l   #0Ah, r3
  FFF7B5F7  04371000          bra.a   loc_FFF7C62E  ; XREF OUT: 0xFFF7C62E:loc_FFF7C62E
; --- Chunk 0xFFF7C62E..0xFFF7C861 ---
loc_FFF7C62E:
  ; XREF IN: 0xFFF7B5F7(Code_Near_Jump)
  FFF7C62E  6E6D              pushm   r6-r13
  FFF7C630  6040              sub     #4, sp
  FFF7C632  6609              mov.l   #0, r9
  FFF7C634  EF9B              mov.l   r9, r11
  FFF7C636  EF38              mov.l   r3, r8
  FFF7C638  E302              mov.l   r2, 24h+var_24[sp]
  FFF7C63A  EF17              mov.l   r1, r7
  FFF7C63C  FBD246D5F9FF      mov.l   #unk_FFF9D546, r13  ; XREF OUT: 0xFFF9D546:unk_FFF9D546
  FFF7C642  EF1C              mov.l   r1, r12
loc_FFF7C644:
  ; XREF IN: 0xFFF7C65C(Code_Near_Jump)
  FFF7C644  5875              movu.b  [r7], r5
  FFF7C646  FEC5D4            movu.b  [r5, r13], r4
  FFF7C649  7C64              btst    #6, r4
  FFF7C64B  2013              beq.b   loc_FFF7C65E  ; XREF OUT: 0xFFF7C65E:loc_FFF7C65E
  FFF7C64D  6217              add     #1, r7
  FFF7C64F  EF71              mov.l   r7, r1
  FFF7C651  EFC2              mov.l   r12, r2
  FFF7C653  05740400          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C657  6101              cmp     #0, r1
  FFF7C659  3B0302            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
  FFF7C65C  2EE8              bra.b   loc_FFF7C644  ; XREF OUT: 0xFFF7C644:loc_FFF7C644
loc_FFF7C65E:
  ; XREF IN: 0xFFF7C64B(Code_Near_Jump)
  FFF7C65E  75552B            cmp     #2Bh, r5 ; '+'
  FFF7C661  16                beq.s   loc_FFF7C667  ; XREF OUT: 0xFFF7C667:loc_FFF7C667
  FFF7C662  75552D            cmp     #2Dh, r5 ; '-'
  FFF7C665  2117              bne.b   loc_FFF7C67C  ; XREF OUT: 0xFFF7C67C:loc_FFF7C67C
loc_FFF7C667:
  ; XREF IN: 0xFFF7C661(Code_Near_Jump)
  FFF7C667  75552D            cmp     #2Dh, r5 ; '-'
  FFF7C66A  1B                bne.s   loc_FFF7C66D  ; XREF OUT: 0xFFF7C66D:loc_FFF7C66D
  FFF7C66B  661B              mov.l   #1, r11
loc_FFF7C66D:
  ; XREF IN: 0xFFF7C66A(Code_Near_Jump)
  FFF7C66D  6217              add     #1, r7
  FFF7C66F  EF71              mov.l   r7, r1
  FFF7C671  EFC2              mov.l   r12, r2
  FFF7C673  05540400          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C677  6101              cmp     #0, r1
  FFF7C679  3BE301            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
loc_FFF7C67C:
  ; XREF IN: 0xFFF7C665(Code_Near_Jump)
  FFF7C67C  6108              cmp     #0, r8
  FFF7C67E  2158              bne.b   loc_FFF7C6D6  ; XREF OUT: 0xFFF7C6D6:loc_FFF7C6D6
  FFF7C680  5872              movu.b  [r7], r2
  FFF7C682  755230            cmp     #30h, r2 ; '0'
  FFF7C685  2146              bne.b   loc_FFF7C6CB  ; XREF OUT: 0xFFF7C6CB:loc_FFF7C6CB
  FFF7C687  6217              add     #1, r7
  FFF7C689  EF71              mov.l   r7, r1
  FFF7C68B  EFC2              mov.l   r12, r2
  FFF7C68D  053A0400          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C691  6101              cmp     #0, r1
  FFF7C693  3BC901            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
  FFF7C696  5872              movu.b  [r7], r2
  FFF7C698  FEC2D5            movu.b  [r2, r13], r5
  FFF7C69B  EF24              mov.l   r2, r4
  FFF7C69D  EF53              mov.l   r5, r3
  FFF7C69F  6413              and     #1, r3
  FFF7C6A1  14                beq.s   loc_FFF7C6A5  ; XREF OUT: 0xFFF7C6A5:loc_FFF7C6A5
  FFF7C6A2  712420            add     #20h, r2, r4 ; ' '
loc_FFF7C6A5:
  ; XREF IN: 0xFFF7C6A1(Code_Near_Jump)
  FFF7C6A5  755478            cmp     #78h, r4 ; 'x'
  FFF7C6A8  211F              bne.b   loc_FFF7C6C7  ; XREF OUT: 0xFFF7C6C7:loc_FFF7C6C7
  FFF7C6AA  6217              add     #1, r7
  FFF7C6AC  EF71              mov.l   r7, r1
  FFF7C6AE  EFC2              mov.l   r12, r2
  FFF7C6B0  05170400          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C6B4  6101              cmp     #0, r1
  FFF7C6B6  3BA601            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
  FFF7C6B9  5872              movu.b  [r7], r2
  FFF7C6BB  754810            mov.l   #10h, r8
  FFF7C6BE  FEC2D3            movu.b  [r2, r13], r3
  FFF7C6C1  EF35              mov.l   r3, r5
  FFF7C6C3  6413              and     #1, r3
  FFF7C6C5  2E5C              bra.b   loc_FFF7C721  ; XREF OUT: 0xFFF7C721:loc_FFF7C721
loc_FFF7C6C7:
  ; XREF IN: 0xFFF7C6A8(Code_Near_Jump)
  FFF7C6C7  6688              mov.l   #8, r8
  FFF7C6C9  2E5C              bra.b   loc_FFF7C725  ; XREF OUT: 0xFFF7C725:loc_FFF7C725
loc_FFF7C6CB:
  ; XREF IN: 0xFFF7C685(Code_Near_Jump)
  FFF7C6CB  FEC2D5            movu.b  [r2, r13], r5
  FFF7C6CE  66A8              mov.l   #0Ah, r8
  FFF7C6D0  EF53              mov.l   r5, r3
  FFF7C6D2  6413              and     #1, r3
  FFF7C6D4  2E51              bra.b   loc_FFF7C725  ; XREF OUT: 0xFFF7C725:loc_FFF7C725
loc_FFF7C6D6:
  ; XREF IN: 0xFFF7C67E(Code_Near_Jump)
  FFF7C6D6  755810            cmp     #10h, r8
  FFF7C6D9  212C              bne.b   loc_FFF7C705  ; XREF OUT: 0xFFF7C705:loc_FFF7C705
  FFF7C6DB  5875              movu.b  [r7], r5
  FFF7C6DD  755530            cmp     #30h, r5 ; '0'
  FFF7C6E0  2125              bne.b   loc_FFF7C705  ; XREF OUT: 0xFFF7C705:loc_FFF7C705
  FFF7C6E2  6217              add     #1, r7
  FFF7C6E4  5873              movu.b  [r7], r3
  FFF7C6E6  FEC3D5            movu.b  [r3, r13], r5
  FFF7C6E9  7C05              btst    #0, r5
  FFF7C6EB  15                beq.s   loc_FFF7C6F0  ; XREF OUT: 0xFFF7C6F0:loc_FFF7C6F0
  FFF7C6EC  713520            add     #20h, r3, r5 ; ' '
  FFF7C6EF  0B                bra.s   loc_FFF7C6F2  ; XREF OUT: 0xFFF7C6F2:loc_FFF7C6F2
loc_FFF7C6F0:
  ; XREF IN: 0xFFF7C6EB(Code_Near_Jump)
  FFF7C6F0  EF35              mov.l   r3, r5
loc_FFF7C6F2:
  ; XREF IN: 0xFFF7C6EF(Code_Near_Jump)
  FFF7C6F2  755578            cmp     #78h, r5 ; 'x'
  FFF7C6F5  1B                bne.s   loc_FFF7C6F8  ; XREF OUT: 0xFFF7C6F8:loc_FFF7C6F8
  FFF7C6F6  6217              add     #1, r7
loc_FFF7C6F8:
  ; XREF IN: 0xFFF7C6F5(Code_Near_Jump)
  FFF7C6F8  EF71              mov.l   r7, r1
  FFF7C6FA  EFC2              mov.l   r12, r2
  FFF7C6FC  05CB0300          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C700  6101              cmp     #0, r1
  FFF7C702  3B5A01            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
loc_FFF7C705:
  ; XREF IN: 0xFFF7C6D9(Code_Near_Jump), 0xFFF7C6E0(Code_Near_Jump)
  FFF7C705  6128              cmp     #2, r8
  FFF7C707  2805              bge.b   loc_FFF7C70C  ; XREF OUT: 0xFFF7C70C:loc_FFF7C70C
  FFF7C709  383D01            bra.w   loc_FFF7C846  ; XREF OUT: 0xFFF7C846:loc_FFF7C846
loc_FFF7C70C:
  ; XREF IN: 0xFFF7C707(Code_Near_Jump)
  FFF7C70C  755824            cmp     #24h, r8 ; '$'
  FFF7C70F  2B05              ble.b   loc_FFF7C714  ; XREF OUT: 0xFFF7C714:loc_FFF7C714
  FFF7C711  383501            bra.w   loc_FFF7C846  ; XREF OUT: 0xFFF7C846:loc_FFF7C846
loc_FFF7C714:
  ; XREF IN: 0xFFF7C70F(Code_Near_Jump)
  FFF7C714  5872              movu.b  [r7], r2
  FFF7C716  FEC2D5            movu.b  [r2, r13], r5
  FFF7C719  EF53              mov.l   r5, r3
  FFF7C71B  6413              and     #1, r3
  FFF7C71D  61A8              cmp     #0Ah, r8
  FFF7C71F  2B06              ble.b   loc_FFF7C725  ; XREF OUT: 0xFFF7C725:loc_FFF7C725
loc_FFF7C721:
  ; XREF IN: 0xFFF7C6C5(Code_Near_Jump)
  FFF7C721  718656            add     #56h, r8, r6 ; 'V'
  FFF7C724  0C                bra.s   loc_FFF7C728  ; XREF OUT: 0xFFF7C728:loc_FFF7C728
loc_FFF7C725:
  ; XREF IN: 0xFFF7C6C9(Code_Near_Jump), 0xFFF7C6D4(Code_Near_Jump), 0xFFF7C71F(Code_Near_Jump)
  FFF7C725  71862F            add     #2Fh, r8, r6 ; '/'
loc_FFF7C728:
  ; XREF IN: 0xFFF7C724(Code_Near_Jump)
  FFF7C728  FD74C507          tst     #7, r5
  FFF7C72C  3AC000            beq.w   loc_FFF7C7EC  ; XREF OUT: 0xFFF7C7EC:loc_FFF7C7EC
  FFF7C72F  EF25              mov.l   r2, r5
  FFF7C731  6103              cmp     #0, r3
  FFF7C733  14                beq.s   loc_FFF7C737  ; XREF OUT: 0xFFF7C737:loc_FFF7C737
  FFF7C734  712520            add     #20h, r2, r5 ; ' '
loc_FFF7C737:
  ; XREF IN: 0xFFF7C733(Code_Near_Jump)
  FFF7C737  5B66              movu.b  r6, r6
  FFF7C739  4765              cmp     r6, r5
  FFF7C73B  2B05              ble.b   loc_FFF7C740  ; XREF OUT: 0xFFF7C740:loc_FFF7C740
  FFF7C73D  38AF00            bra.w   loc_FFF7C7EC  ; XREF OUT: 0xFFF7C7EC:loc_FFF7C7EC
loc_FFF7C740:
  ; XREF IN: 0xFFF7C73B(Code_Near_Jump), 0xFFF7C756(Code_Near_Jump)
  FFF7C740  5875              movu.b  [r7], r5
  FFF7C742  755530            cmp     #30h, r5 ; '0'
  FFF7C745  2113              bne.b   loc_FFF7C758  ; XREF OUT: 0xFFF7C758:loc_FFF7C758
  FFF7C747  6217              add     #1, r7
  FFF7C749  EF71              mov.l   r7, r1
  FFF7C74B  EFC2              mov.l   r12, r2
  FFF7C74D  057A0300          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C751  6101              cmp     #0, r1
  FFF7C753  3B0901            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
  FFF7C756  2EEA              bra.b   loc_FFF7C740  ; XREF OUT: 0xFFF7C740:loc_FFF7C740
loc_FFF7C758:
  ; XREF IN: 0xFFF7C745(Code_Near_Jump)
  FFF7C758  660A              mov.l   #0, r10
  FFF7C75A  EFA9              mov.l   r10, r9
loc_FFF7C75C:
  ; XREF IN: 0xFFF7C7B6(Code_Near_Jump)
  FFF7C75C  5872              movu.b  [r7], r2
  FFF7C75E  FEC2D4            movu.b  [r2, r13], r4
  FFF7C761  FD74C407          tst     #7, r4
  FFF7C765  2053              beq.b   loc_FFF7C7B8  ; XREF OUT: 0xFFF7C7B8:loc_FFF7C7B8
  FFF7C767  EF43              mov.l   r4, r3
  FFF7C769  EF25              mov.l   r2, r5
  FFF7C76B  6413              and     #1, r3
  FFF7C76D  14                beq.s   loc_FFF7C771  ; XREF OUT: 0xFFF7C771:loc_FFF7C771
  FFF7C76E  712520            add     #20h, r2, r5 ; ' '
loc_FFF7C771:
  ; XREF IN: 0xFFF7C76D(Code_Near_Jump)
  FFF7C771  4765              cmp     r6, r5
  FFF7C773  2A45              bgt.b   loc_FFF7C7B8  ; XREF OUT: 0xFFF7C7B8:loc_FFF7C7B8
  FFF7C775  610A              cmp     #0, r10
  FFF7C777  2130              bne.b   loc_FFF7C7A7  ; XREF OUT: 0xFFF7C7A7:loc_FFF7C7A7
  FFF7C779  7C24              btst    #2, r4
  FFF7C77B  16                beq.s   loc_FFF7C781  ; XREF OUT: 0xFFF7C781:loc_FFF7C781
  FFF7C77C  7124D0            add     #-30h, r2, r4
  FFF7C77F  2E0D              bra.b   loc_FFF7C78C  ; XREF OUT: 0xFFF7C78C:loc_FFF7C78C
loc_FFF7C781:
  ; XREF IN: 0xFFF7C77B(Code_Near_Jump)
  FFF7C781  EF25              mov.l   r2, r5
  FFF7C783  6103              cmp     #0, r3
  FFF7C785  14                beq.s   loc_FFF7C789  ; XREF OUT: 0xFFF7C789:loc_FFF7C789
  FFF7C786  712520            add     #20h, r2, r5 ; ' '
loc_FFF7C789:
  ; XREF IN: 0xFFF7C785(Code_Near_Jump)
  FFF7C789  7154A9            add     #-57h, r5, r4
loc_FFF7C78C:
  ; XREF IN: 0xFFF7C77F(Code_Near_Jump)
  FFF7C78C  FB32FFFFFF7F      mov.l   #7FFFFFFFh, r3
  FFF7C792  FF0543            sub     r4, r3, r5
  FFF7C795  4BB5              add     r11, r5
  FFF7C797  FC2785            divu    r8, r5
  FFF7C79A  4759              cmp     r5, r9
  FFF7C79C  2505              bleu.b  loc_FFF7C7A1  ; XREF OUT: 0xFFF7C7A1:loc_FFF7C7A1
  FFF7C79E  661A              mov.l   #1, r10
  FFF7C7A0  0F                bra.s   loc_FFF7C7A7  ; XREF OUT: 0xFFF7C7A7:loc_FFF7C7A7
loc_FFF7C7A1:
  ; XREF IN: 0xFFF7C79C(Code_Near_Jump)
  FFF7C7A1  FF3598            mul     r9, r8, r5
  FFF7C7A4  FF2954            add     r5, r4, r9
loc_FFF7C7A7:
  ; XREF IN: 0xFFF7C777(Code_Near_Jump), 0xFFF7C7A0(Code_Near_Jump)
  FFF7C7A7  6217              add     #1, r7
  FFF7C7A9  EF71              mov.l   r7, r1
  FFF7C7AB  EFC2              mov.l   r12, r2
  FFF7C7AD  051A0300          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C7B1  6101              cmp     #0, r1
  FFF7C7B3  3BA900            bne.w   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
  FFF7C7B6  2EA6              bra.b   loc_FFF7C75C  ; XREF OUT: 0xFFF7C75C:loc_FFF7C75C
loc_FFF7C7B8:
  ; XREF IN: 0xFFF7C765(Code_Near_Jump), 0xFFF7C773(Code_Near_Jump)
  FFF7C7B8  610A              cmp     #0, r10
  FFF7C7BA  2113              bne.b   loc_FFF7C7CD  ; XREF OUT: 0xFFF7C7CD:loc_FFF7C7CD
  FFF7C7BC  6414              and     #1, r4
  FFF7C7BE  EF43              mov.l   r4, r3
  FFF7C7C0  610B              cmp     #0, r11
  FFF7C7C2  202A              beq.b   loc_FFF7C7EC  ; XREF OUT: 0xFFF7C7EC:loc_FFF7C7EC
  FFF7C7C4  EF95              mov.l   r9, r5
  FFF7C7C6  7515FF            mul     #-1, r5
  FFF7C7C9  EF59              mov.l   r5, r9
  FFF7C7CB  2E21              bra.b   loc_FFF7C7EC  ; XREF OUT: 0xFFF7C7EC:loc_FFF7C7EC
loc_FFF7C7CD:
  ; XREF IN: 0xFFF7C7BA(Code_Near_Jump)
  FFF7C7CD  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C7D3  F84622            mov.l   #22h, [r4] ; '"'
  FFF7C7D6  5872              movu.b  [r7], r2
  FFF7C7D8  FB9200000080      mov.l   #80000000h, r9
  FFF7C7DE  FEC2D3            movu.b  [r2, r13], r3
  FFF7C7E1  6413              and     #1, r3
  FFF7C7E3  610B              cmp     #0, r11
  FFF7C7E5  1F                bne.s   loc_FFF7C7EC  ; XREF OUT: 0xFFF7C7EC:loc_FFF7C7EC
  FFF7C7E6  FB92FFFFFF7F      mov.l   #7FFFFFFFh, r9
loc_FFF7C7EC:
  ; XREF IN: 0xFFF7C72C(Code_Near_Jump), 0xFFF7C73D(Code_Near_Jump), 0xFFF7C7C2(Code_Near_Jump), 0xFFF7C7CB(Code_Near_Jump), 0xFFF7C7E5(Code_Near_Jump)
  FFF7C7EC  EF25              mov.l   r2, r5
  FFF7C7EE  6103              cmp     #0, r3
  FFF7C7F0  14                beq.s   loc_FFF7C7F4  ; XREF OUT: 0xFFF7C7F4:loc_FFF7C7F4
  FFF7C7F1  712520            add     #20h, r2, r5 ; ' '
loc_FFF7C7F4:
  ; XREF IN: 0xFFF7C7F0(Code_Near_Jump)
  FFF7C7F4  755575            cmp     #75h, r5 ; 'u'
  FFF7C7F7  211E              bne.b   loc_FFF7C815  ; XREF OUT: 0xFFF7C815:loc_FFF7C815
  FFF7C7F9  6217              add     #1, r7
  FFF7C7FB  5872              movu.b  [r7], r2
  FFF7C7FD  FEC2D3            movu.b  [r2, r13], r3
  FFF7C800  EF25              mov.l   r2, r5
  FFF7C802  6413              and     #1, r3
  FFF7C804  14                beq.s   loc_FFF7C808  ; XREF OUT: 0xFFF7C808:loc_FFF7C808
  FFF7C805  712520            add     #20h, r2, r5 ; ' '
loc_FFF7C808:
  ; XREF IN: 0xFFF7C804(Code_Near_Jump)
  FFF7C808  75556C            cmp     #6Ch, r5 ; 'l'
  FFF7C80B  1A                bne.s   loc_FFF7C815  ; XREF OUT: 0xFFF7C815:loc_FFF7C815
  FFF7C80C  6217              add     #1, r7
  FFF7C80E  5872              movu.b  [r7], r2
  FFF7C810  FEC2D3            movu.b  [r2, r13], r3
  FFF7C813  6413              and     #1, r3
loc_FFF7C815:
  ; XREF IN: 0xFFF7C7F7(Code_Near_Jump), 0xFFF7C80B(Code_Near_Jump)
  FFF7C815  EF25              mov.l   r2, r5
  FFF7C817  6103              cmp     #0, r3
  FFF7C819  14                beq.s   loc_FFF7C81D  ; XREF OUT: 0xFFF7C81D:loc_FFF7C81D
  FFF7C81A  712520            add     #20h, r2, r5 ; ' '
loc_FFF7C81D:
  ; XREF IN: 0xFFF7C819(Code_Near_Jump)
  FFF7C81D  75556C            cmp     #6Ch, r5 ; 'l'
  FFF7C820  2118              bne.b   loc_FFF7C838  ; XREF OUT: 0xFFF7C838:loc_FFF7C838
  FFF7C822  6217              add     #1, r7
  FFF7C824  5873              movu.b  [r7], r3
  FFF7C826  FEC3D5            movu.b  [r3, r13], r5
  FFF7C829  7C05              btst    #0, r5
  FFF7C82B  15                beq.s   loc_FFF7C830  ; XREF OUT: 0xFFF7C830:loc_FFF7C830
  FFF7C82C  713520            add     #20h, r3, r5 ; ' '
  FFF7C82F  0B                bra.s   loc_FFF7C832  ; XREF OUT: 0xFFF7C832:loc_FFF7C832
loc_FFF7C830:
  ; XREF IN: 0xFFF7C82B(Code_Near_Jump)
  FFF7C830  EF35              mov.l   r3, r5
loc_FFF7C832:
  ; XREF IN: 0xFFF7C82F(Code_Near_Jump)
  FFF7C832  755575            cmp     #75h, r5 ; 'u'
  FFF7C835  1B                bne.s   loc_FFF7C838  ; XREF OUT: 0xFFF7C838:loc_FFF7C838
  FFF7C836  6217              add     #1, r7
loc_FFF7C838:
  ; XREF IN: 0xFFF7C820(Code_Near_Jump), 0xFFF7C835(Code_Near_Jump)
  FFF7C838  EF71              mov.l   r7, r1
  FFF7C83A  EFC2              mov.l   r12, r2
  FFF7C83C  058B0200          bsr.a   sub_FFF7CAC7  ; XREF OUT: 0xFFF7CAC7:sub_FFF7CAC7
  FFF7C840  6101              cmp     #0, r1
  FFF7C842  211A              bne.b   loc_FFF7C85C  ; XREF OUT: 0xFFF7C85C:loc_FFF7C85C
  FFF7C844  2E0C              bra.b   loc_FFF7C850  ; XREF OUT: 0xFFF7C850:loc_FFF7C850
loc_FFF7C846:
  ; XREF IN: 0xFFF7C709(Code_Near_Jump), 0xFFF7C711(Code_Near_Jump)
  FFF7C846  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C84C  F84AB004          mov.l   #4B0h, [r4]
loc_FFF7C850:
  ; XREF IN: 0xFFF7C844(Code_Near_Jump)
  FFF7C850  EC0F              mov.l   24h+var_24[sp], r15
  FFF7C852  610F              cmp     #0, r15
  FFF7C854  13                beq.s   loc_FFF7C857  ; XREF OUT: 0xFFF7C857:loc_FFF7C857
  FFF7C855  E3F7              mov.l   r7, [r15]
loc_FFF7C857:
  ; XREF IN: 0xFFF7C854(Code_Near_Jump)
  FFF7C857  EF91              mov.l   r9, r1
  FFF7C859  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF7C85C:
  ; XREF IN: 0xFFF7C659(Code_Near_Jump), 0xFFF7C679(Code_Near_Jump), 0xFFF7C693(Code_Near_Jump), 0xFFF7C6B6(Code_Near_Jump), 0xFFF7C702(Code_Near_Jump), 0xFFF7C753(Code_Near_Jump), 0xFFF7C7B3(Code_Near_Jump), 0xFFF7C842(Code_Near_Jump)
  FFF7C85C  6601              mov.l   #0, r1
  FFF7C85E  3F6D09            rtsd    #24h, r6-r13 ; '$'
