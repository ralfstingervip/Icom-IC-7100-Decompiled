; ============================================================================
; Function: sub_FFF37ADE
; Address:  0xFFF37ADE - 0xFFF37AED (size=273 bytes, chunks=2)
; Callees (5):
;   -> 0xFFF4B5A4 (sub_FFF4B5A4) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF4B787 (sub_FFF4B787) [Code_Near_Call]
;   -> 0xFFF4B9CE (sub_FFF4B9CE) [Code_Near_Call]
;   -> 0xFFF4B9F6 (sub_FFF4B9F6) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37ADE..0xFFF37AED ---
sub_FFF37ADE:
  ; XREF IN: 0xFFF7FF08(Data_Offset)
  FFF37ADE  FB422FB6F9FF      mov.l   #unk_FFF9B62F, r4  ; XREF OUT: 0xFFF9B62F:unk_FFF9B62F
  FFF37AE4  5B15              movu.b  r1, r5
  FFF37AE6  FEC541            movu.b  [r5, r4], r1
  FFF37AE9  04D73A01          bra.a   loc_FFF4B5C0  ; XREF OUT: 0xFFF4B5C0:loc_FFF4B5C0
; --- Chunk 0xFFF4B5C0..0xFFF4B6C2 ---
loc_FFF4B5C0:
  ; XREF IN: 0xFFF37AE9(Code_Near_Jump)
  FFF4B5C0  6E67              pushm   r6-r7
  FFF4B5C2  EF16              mov.l   r1, r6
  FFF4B5C4  39E0FF            bsr.w   sub_FFF4B5A4  ; XREF OUT: 0xFFF4B5A4:sub_FFF4B5A4
  FFF4B5C7  FB7242D3F8FF      mov.l   #unk_FFF8D342, r7  ; XREF OUT: 0xFFF8D342:unk_FFF8D342
  FFF4B5CD  6C11              shll    #1, r1
  FFF4B5CF  5B65              movu.b  r6, r5
  FFF4B5D1  4B17              add     r1, r7
  FFF4B5D3  75551A            cmp     #1Ah, r5
  FFF4B5D6  2134              bne.b   loc_FFF4B60A  ; XREF OUT: 0xFFF4B60A:loc_FFF4B60A
  FFF4B5D8  05D27FFF          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF4B5DC  6616              mov.l   #1, r6
  FFF4B5DE  6101              cmp     #0, r1
  FFF4B5E0  3BDD00            bne.w   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
  FFF4B5E3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4B5E9  F457              btst    #7, [r5].b
  FFF4B5EB  3BD200            bne.w   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
  FFF4B5EE  F477              btst    #7, [r7].b
  FFF4B5F0  3BCD00            bne.w   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
  FFF4B5F3  6601              mov.l   #0, r1
  FFF4B5F5  399201            bsr.w   sub_FFF4B787  ; XREF OUT: 0xFFF4B787:sub_FFF4B787
  FFF4B5F8  6101              cmp     #0, r1
  FFF4B5FA  3AAF00            beq.w   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B5FD  6611              mov.l   #1, r1
  FFF4B5FF  398801            bsr.w   sub_FFF4B787  ; XREF OUT: 0xFFF4B787:sub_FFF4B787
  FFF4B602  6101              cmp     #0, r1
  FFF4B604  3AA500            beq.w   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B607  38B600            bra.w   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B60A:
  ; XREF IN: 0xFFF4B5D6(Code_Near_Jump)
  FFF4B60A  755530            cmp     #30h, r5 ; '0'
  FFF4B60D  2114              bne.b   loc_FFF4B621  ; XREF OUT: 0xFFF4B621:loc_FFF4B621
  FFF4B60F  F476              btst    #6, [r7].b
  FFF4B611  2129              bne.b   loc_FFF4B63A  ; XREF OUT: 0xFFF4B63A:loc_FFF4B63A
  FFF4B613  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B619  B04D              movu.b  1[r4], r5
  FFF4B61B  6105              cmp     #0, r5
  FFF4B61D  211D              bne.b   loc_FFF4B63A  ; XREF OUT: 0xFFF4B63A:loc_FFF4B63A
  FFF4B61F  2E16              bra.b   loc_FFF4B635  ; XREF OUT: 0xFFF4B635:loc_FFF4B635
loc_FFF4B621:
  ; XREF IN: 0xFFF4B60D(Code_Near_Jump)
  FFF4B621  755531            cmp     #31h, r5 ; '1'
  FFF4B624  211B              bne.b   loc_FFF4B63F  ; XREF OUT: 0xFFF4B63F:loc_FFF4B63F
  FFF4B626  F476              btst    #6, [r7].b
  FFF4B628  2112              bne.b   loc_FFF4B63A  ; XREF OUT: 0xFFF4B63A:loc_FFF4B63A
  FFF4B62A  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B630  B04D              movu.b  1[r4], r5
  FFF4B632  6105              cmp     #0, r5
  FFF4B634  16                beq.s   loc_FFF4B63A  ; XREF OUT: 0xFFF4B63A:loc_FFF4B63A
loc_FFF4B635:
  ; XREF IN: 0xFFF4B61F(Code_Near_Jump)
  FFF4B635  6606              mov.l   #0, r6
  FFF4B637  388600            bra.w   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B63A:
  ; XREF IN: 0xFFF4B611(Code_Near_Jump), 0xFFF4B61D(Code_Near_Jump), 0xFFF4B628(Code_Near_Jump), 0xFFF4B634(Code_Near_Jump)
  FFF4B63A  6616              mov.l   #1, r6
  FFF4B63C  388100            bra.w   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B63F:
  ; XREF IN: 0xFFF4B624(Code_Near_Jump)
  FFF4B63F  755519            cmp     #19h, r5
  FFF4B642  201D              beq.b   loc_FFF4B65F  ; XREF OUT: 0xFFF4B65F:loc_FFF4B65F
  FFF4B644  755532            cmp     #32h, r5 ; '2'
  FFF4B647  2018              beq.b   loc_FFF4B65F  ; XREF OUT: 0xFFF4B65F:loc_FFF4B65F
  FFF4B649  75551B            cmp     #1Bh, r5
  FFF4B64C  201A              beq.b   loc_FFF4B666  ; XREF OUT: 0xFFF4B666:loc_FFF4B666
  FFF4B64E  75551C            cmp     #1Ch, r5
  FFF4B651  2041              beq.b   loc_FFF4B692  ; XREF OUT: 0xFFF4B692:loc_FFF4B692
  FFF4B653  755533            cmp     #33h, r5 ; '3'
  FFF4B656  2057              beq.b   loc_FFF4B6AD  ; XREF OUT: 0xFFF4B6AD:loc_FFF4B6AD
  FFF4B658  755534            cmp     #34h, r5 ; '4'
  FFF4B65B  2058              beq.b   loc_FFF4B6B3  ; XREF OUT: 0xFFF4B6B3:loc_FFF4B6B3
  FFF4B65D  2E5E              bra.b   loc_FFF4B6BB  ; XREF OUT: 0xFFF4B6BB:loc_FFF4B6BB
loc_FFF4B65F:
  ; XREF IN: 0xFFF4B642(Code_Near_Jump), 0xFFF4B647(Code_Near_Jump)
  FFF4B65F  F474              btst    #4, [r7].b
  FFF4B661  FCDB52            scgeu.l r5
  FFF4B664  2E54              bra.b   loc_FFF4B6B8  ; XREF OUT: 0xFFF4B6B8:loc_FFF4B6B8
loc_FFF4B666:
  ; XREF IN: 0xFFF4B64C(Code_Near_Jump)
  FFF4B666  6616              mov.l   #1, r6
  FFF4B668  F473              btst    #3, [r7].b
  FFF4B66A  2153              bne.b   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
  FFF4B66C  6601              mov.l   #0, r1
  FFF4B66E  396003            bsr.w   sub_FFF4B9CE  ; XREF OUT: 0xFFF4B9CE:sub_FFF4B9CE
  FFF4B671  6101              cmp     #0, r1
  FFF4B673  2036              beq.b   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B675  6611              mov.l   #1, r1
  FFF4B677  395703            bsr.w   sub_FFF4B9CE  ; XREF OUT: 0xFFF4B9CE:sub_FFF4B9CE
  FFF4B67A  6101              cmp     #0, r1
  FFF4B67C  202D              beq.b   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B67E  6621              mov.l   #2, r1
  FFF4B680  394E03            bsr.w   sub_FFF4B9CE  ; XREF OUT: 0xFFF4B9CE:sub_FFF4B9CE
  FFF4B683  6101              cmp     #0, r1
  FFF4B685  2024              beq.b   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B687  6631              mov.l   #3, r1
  FFF4B689  394503            bsr.w   sub_FFF4B9CE  ; XREF OUT: 0xFFF4B9CE:sub_FFF4B9CE
  FFF4B68C  6101              cmp     #0, r1
  FFF4B68E  201B              beq.b   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B690  2E2D              bra.b   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B692:
  ; XREF IN: 0xFFF4B651(Code_Near_Jump)
  FFF4B692  6616              mov.l   #1, r6
  FFF4B694  F472              btst    #2, [r7].b
  FFF4B696  2127              bne.b   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
  FFF4B698  6601              mov.l   #0, r1
  FFF4B69A  395C03            bsr.w   sub_FFF4B9F6  ; XREF OUT: 0xFFF4B9F6:sub_FFF4B9F6
  FFF4B69D  6101              cmp     #0, r1
  FFF4B69F  12                beq.s   loc_FFF4B6A9  ; XREF OUT: 0xFFF4B6A9:loc_FFF4B6A9
  FFF4B6A0  6611              mov.l   #1, r1
  FFF4B6A2  395403            bsr.w   sub_FFF4B9F6  ; XREF OUT: 0xFFF4B9F6:sub_FFF4B9F6
  FFF4B6A5  6101              cmp     #0, r1
  FFF4B6A7  2116              bne.b   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B6A9:
  ; XREF IN: 0xFFF4B5FA(Code_Near_Jump), 0xFFF4B604(Code_Near_Jump), 0xFFF4B673(Code_Near_Jump), 0xFFF4B67C(Code_Near_Jump), 0xFFF4B685(Code_Near_Jump), 0xFFF4B68E(Code_Near_Jump), 0xFFF4B69F(Code_Near_Jump)
  FFF4B6A9  6606              mov.l   #0, r6
  FFF4B6AB  2E12              bra.b   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B6AD:
  ; XREF IN: 0xFFF4B656(Code_Near_Jump)
  FFF4B6AD  F471              btst    #1, [r7].b
  FFF4B6AF  FCDB52            scgeu.l r5
  FFF4B6B2  0E                bra.s   loc_FFF4B6B8  ; XREF OUT: 0xFFF4B6B8:loc_FFF4B6B8
loc_FFF4B6B3:
  ; XREF IN: 0xFFF4B65B(Code_Near_Jump)
  FFF4B6B3  F470              btst    #0, [r7].b
  FFF4B6B5  FCDB52            scgeu.l r5
loc_FFF4B6B8:
  ; XREF IN: 0xFFF4B664(Code_Near_Jump), 0xFFF4B6B2(Code_Near_Jump)
  FFF4B6B8  EF56              mov.l   r5, r6
  FFF4B6BA  0B                bra.s   loc_FFF4B6BD  ; XREF OUT: 0xFFF4B6BD:loc_FFF4B6BD
loc_FFF4B6BB:
  ; XREF IN: 0xFFF4B65D(Code_Near_Jump)
  FFF4B6BB  6616              mov.l   #1, r6
loc_FFF4B6BD:
  ; XREF IN: 0xFFF4B5E0(Code_Near_Jump), 0xFFF4B5EB(Code_Near_Jump), 0xFFF4B5F0(Code_Near_Jump), 0xFFF4B607(Code_Near_Jump), 0xFFF4B637(Code_Near_Jump), 0xFFF4B63C(Code_Near_Jump), 0xFFF4B66A(Code_Near_Jump), 0xFFF4B690(Code_Near_Jump), ... (+4)
  FFF4B6BD  5B61              movu.b  r6, r1
  FFF4B6BF  3F6702            rtsd    #8, r6-r7
