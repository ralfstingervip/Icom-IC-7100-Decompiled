; ============================================================================
; Function: sub_FFF1B612
; Address:  0xFFF1B612 - 0xFFF1B771 (size=351 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42FEC (sub_FFF42FC7) [Code_Near_Call]
; Callees (16):
;   -> 0xFFF1C947 (sub_FFF1C947) [Code_Near_Call]
;   -> 0xFFF1C961 (sub_FFF1C961) [Code_Near_Call]
;   -> 0xFFF1C9EF (sub_FFF1C9EF) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
;   -> 0xFFF1753A (sub_FFF1753A) [Code_Near_Call]
;   -> 0xFFF1D455 (sub_FFF1D455) [Code_Near_Call]
;   -> 0xFFF1D575 (sub_FFF1D575) [Code_Near_Call]
;   -> 0xFFF1D5ED (sub_FFF1D5ED) [Code_Near_Call]
;   -> 0xFFF1D620 (sub_FFF1D620) [Code_Near_Call]
;   -> 0xFFF1D541 (sub_FFF1D541) [Code_Near_Call]
;   -> 0xFFF0D6E7 (sub_FFF0D6E7) [Code_Near_Call]
;   -> 0xFFF1D658 (sub_FFF1D658) [Code_Near_Call]
;   -> 0xFFF06E59 (sub_FFF06E59) [Code_Near_Call]
;   -> 0xFFF06CA3 (sub_FFF06CA3) [Code_Near_Call]
;   -> 0xFFF1CF43 (sub_FFF1CF3E) [Code_Near_Call]
;   -> 0xFFF1C0A5 (sub_FFF1C0A5) [Code_Near_Call]
; ============================================================================

sub_FFF1B612:
  ; XREF IN: 0xFFF42FEC(Code_Near_Call)
  FFF1B612  6E6A              pushm   r6-r10
  FFF1B614  393313            bsr.w   sub_FFF1C947  ; XREF OUT: 0xFFF1C947:sub_FFF1C947
  FFF1B617  FB3213D60000      mov.l   #byte_D613, r3  ; XREF OUT: 0x0000D613:byte_D613
  FFF1B61D  5835              movu.b  [r3], r5
  FFF1B61F  6611              mov.l   #1, r1
  FFF1B621  6105              cmp     #0, r5
  FFF1B623  13                beq.s   loc_FFF1B626  ; XREF OUT: 0xFFF1B626:loc_FFF1B626
  FFF1B624  6601              mov.l   #0, r1
loc_FFF1B626:
  ; XREF IN: 0xFFF1B623(Code_Near_Jump)
  FFF1B626  393B13            bsr.w   sub_FFF1C961  ; XREF OUT: 0xFFF1C961:sub_FFF1C961
  FFF1B629  39C613            bsr.w   sub_FFF1C9EF  ; XREF OUT: 0xFFF1C9EF:sub_FFF1C9EF
  FFF1B62C  754164            mov.l   #64h, r1 ; 'd'
  FFF1B62F  05736EFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B633  0507BFFF          bsr.a   sub_FFF1753A  ; XREF OUT: 0xFFF1753A:sub_FFF1753A
  FFF1B637  391E1E            bsr.w   sub_FFF1D455  ; XREF OUT: 0xFFF1D455:sub_FFF1D455
  FFF1B63A  6608              mov.l   #0, r8
  FFF1B63C  FB42F8AA0000      mov.l   #byte_AAF8, r4  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF1B642  C348              mov.b   r8, [r4]
  FFF1B644  39311F            bsr.w   sub_FFF1D575  ; XREF OUT: 0xFFF1D575:sub_FFF1D575
  FFF1B647  EF86              mov.l   r8, r6
  FFF1B649  EF87              mov.l   r8, r7
  FFF1B64B  6101              cmp     #0, r1
  FFF1B64D  2127              bne.b   loc_FFF1B674  ; XREF OUT: 0xFFF1B674:loc_FFF1B674
  FFF1B64F  399E1F            bsr.w   sub_FFF1D5ED  ; XREF OUT: 0xFFF1D5ED:sub_FFF1D5ED
  FFF1B652  6101              cmp     #0, r1
  FFF1B654  2020              beq.b   loc_FFF1B674  ; XREF OUT: 0xFFF1B674:loc_FFF1B674
  FFF1B656  39CA1F            bsr.w   sub_FFF1D620  ; XREF OUT: 0xFFF1D620:sub_FFF1D620
  FFF1B659  6101              cmp     #0, r1
  FFF1B65B  2019              beq.b   loc_FFF1B674  ; XREF OUT: 0xFFF1B674:loc_FFF1B674
  FFF1B65D  39E41E            bsr.w   sub_FFF1D541  ; XREF OUT: 0xFFF1D541:sub_FFF1D541
  FFF1B660  6101              cmp     #0, r1
  FFF1B662  2112              bne.b   loc_FFF1B674  ; XREF OUT: 0xFFF1B674:loc_FFF1B674
  FFF1B664  058320FF          bsr.a   sub_FFF0D6E7  ; XREF OUT: 0xFFF0D6E7:sub_FFF0D6E7
  FFF1B668  6101              cmp     #0, r1
  FFF1B66A  1A                bne.s   loc_FFF1B674  ; XREF OUT: 0xFFF1B674:loc_FFF1B674
  FFF1B66B  7541FF            mov.l   #-1, r1
  FFF1B66E  39EA1F            bsr.w   sub_FFF1D658  ; XREF OUT: 0xFFF1D658:sub_FFF1D658
  FFF1B671  6101              cmp     #0, r1
  FFF1B673  13                beq.s   loc_FFF1B676  ; XREF OUT: 0xFFF1B676:loc_FFF1B676
loc_FFF1B674:
  ; XREF IN: 0xFFF1B64D(Code_Near_Jump), 0xFFF1B654(Code_Near_Jump), 0xFFF1B65B(Code_Near_Jump), 0xFFF1B662(Code_Near_Jump), 0xFFF1B66A(Code_Near_Jump)
  FFF1B674  6617              mov.l   #1, r7
loc_FFF1B676:
  ; XREF IN: 0xFFF1B673(Code_Near_Jump)
  FFF1B676  FB3213D60000      mov.l   #byte_D613, r3  ; XREF OUT: 0x0000D613:byte_D613
  FFF1B67C  5835              movu.b  [r3], r5
  FFF1B67E  6614              mov.l   #1, r4
  FFF1B680  6115              cmp     #1, r5
  FFF1B682  204D              beq.b   loc_FFF1B6CF  ; XREF OUT: 0xFFF1B6CF:loc_FFF1B6CF
  FFF1B684  FB4E288008        mov.l   #WDT_TCSR_WINA, r4  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF1B689  F54703            btst    #7, 3[r4].b
  FFF1B68C  2030              beq.b   loc_FFF1B6BC  ; XREF OUT: 0xFFF1B6BC:loc_FFF1B6BC
  FFF1B68E  5A456142          movu.b  4261h[r4], r5
  FFF1B692  6105              cmp     #0, r5
  FFF1B694  1D                bne.s   loc_FFF1B699  ; XREF OUT: 0xFFF1B699:loc_FFF1B699
  FFF1B695  6614              mov.l   #1, r4
  FFF1B697  2E21              bra.b   loc_FFF1B6B8  ; XREF OUT: 0xFFF1B6B8:loc_FFF1B6B8
loc_FFF1B699:
  ; XREF IN: 0xFFF1B694(Code_Near_Jump)
  FFF1B699  5A456142          movu.b  4261h[r4], r5
  FFF1B69D  6604              mov.l   #0, r4
  FFF1B69F  6135              cmp     #3, r5
  FFF1B6A1  200F              beq.b   loc_FFF1B6B0  ; XREF OUT: 0xFFF1B6B0:loc_FFF1B6B0
  FFF1B6A3  FB5210D60000      mov.l   #byte_D610, r5  ; XREF OUT: 0x0000D610:byte_D610
  FFF1B6A9  F457              btst    #7, [r5].b
  FFF1B6AB  FCDB52            scgeu.l r5
  FFF1B6AE  EF54              mov.l   r5, r4
loc_FFF1B6B0:
  ; XREF IN: 0xFFF1B6A1(Code_Near_Jump)
  FFF1B6B0  6618              mov.l   #1, r8
  FFF1B6B2  5B44              movu.b  r4, r4
  FFF1B6B4  6104              cmp     #0, r4
  FFF1B6B6  2019              beq.b   loc_FFF1B6CF  ; XREF OUT: 0xFFF1B6CF:loc_FFF1B6CF
loc_FFF1B6B8:
  ; XREF IN: 0xFFF1B697(Code_Near_Jump)
  FFF1B6B8  6616              mov.l   #1, r6
  FFF1B6BA  2E15              bra.b   loc_FFF1B6CF  ; XREF OUT: 0xFFF1B6CF:loc_FFF1B6CF
loc_FFF1B6BC:
  ; XREF IN: 0xFFF1B68C(Code_Near_Jump)
  FFF1B6BC  6624              mov.l   #2, r4
  FFF1B6BE  6107              cmp     #0, r7
  FFF1B6C0  210F              bne.b   loc_FFF1B6CF  ; XREF OUT: 0xFFF1B6CF:loc_FFF1B6CF
  FFF1B6C2  FB5210D60000      mov.l   #byte_D610, r5  ; XREF OUT: 0x0000D610:byte_D610
  FFF1B6C8  F457              btst    #7, [r5].b
  FFF1B6CA  FCDB52            scgeu.l r5
  FFF1B6CD  EF54              mov.l   r5, r4
loc_FFF1B6CF:
  ; XREF IN: 0xFFF1B682(Code_Near_Jump), 0xFFF1B6B6(Code_Near_Jump), 0xFFF1B6BA(Code_Near_Jump), 0xFFF1B6C0(Code_Near_Jump)
  FFF1B6CF  6603              mov.l   #0, r3
  FFF1B6D1  FBA212D60000      mov.l   #byte_D612, r10  ; XREF OUT: 0x0000D612:byte_D612
  FFF1B6D7  5B49              movu.b  r4, r9
  FFF1B6D9  C3A3              mov.b   r3, [r10]
  FFF1B6DB  6119              cmp     #1, r9
  FFF1B6DD  210F              bne.b   loc_FFF1B6EC  ; XREF OUT: 0xFFF1B6EC:loc_FFF1B6EC
  FFF1B6DF  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF1B6E4  F55440            btst    #4, 40h[r5].b
  FFF1B6E7  1D                bne.s   loc_FFF1B6EC  ; XREF OUT: 0xFFF1B6EC:loc_FFF1B6EC
  FFF1B6E8  6613              mov.l   #1, r3
  FFF1B6EA  C3A3              mov.b   r3, [r10]
loc_FFF1B6EC:
  ; XREF IN: 0xFFF1B6DD(Code_Near_Jump), 0xFFF1B6E7(Code_Near_Jump)
  FFF1B6EC  6106              cmp     #0, r6
  FFF1B6EE  2022              beq.b   loc_FFF1B710  ; XREF OUT: 0xFFF1B710:loc_FFF1B710
  FFF1B6F0  6103              cmp     #0, r3
  FFF1B6F2  211E              bne.b   loc_FFF1B710  ; XREF OUT: 0xFFF1B710:loc_FFF1B710
  FFF1B6F4  7541FA            mov.l   #-6, r1
  FFF1B6F7  05AB6DFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B6FB  7541FA            mov.l   #-6, r1
  FFF1B6FE  05A46DFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B702  7541FA            mov.l   #-6, r1
  FFF1B705  059D6DFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B709  7541FA            mov.l   #-6, r1
  FFF1B70C  05966DFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
loc_FFF1B710:
  ; XREF IN: 0xFFF1B6EE(Code_Near_Jump), 0xFFF1B6F2(Code_Near_Jump)
  FFF1B710  6107              cmp     #0, r7
  FFF1B712  1F                bne.s   loc_FFF1B719  ; XREF OUT: 0xFFF1B719:loc_FFF1B719
  FFF1B713  0546B7FE          bsr.a   sub_FFF06E59  ; XREF OUT: 0xFFF06E59:sub_FFF06E59
  FFF1B717  2E25              bra.b   loc_FFF1B73C  ; XREF OUT: 0xFFF1B73C:loc_FFF1B73C
loc_FFF1B719:
  ; XREF IN: 0xFFF1B712(Code_Near_Jump)
  FFF1B719  FB521C1DF8FF      mov.l   #unk_FFF81D1C, r5  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF1B71F  FB321CC30000      mov.l   #byte_C31C, r3  ; XREF OUT: 0x0000C31C:byte_C31C
  FFF1B725  FB42388A0000      mov.l   #byte_8A38, r4  ; XREF OUT: 0x00008A38:byte_8A38
  FFF1B72B  C253080C          mov.b   0C08h[r5], [r3]
  FFF1B72F  C653280C01        mov.b   0C28h[r5], 1[r3]
  FFF1B734  C653480C02        mov.b   0C48h[r5], 2[r3]
  FFF1B739  F84405            mov.b   #5, [r4]
loc_FFF1B73C:
  ; XREF IN: 0xFFF1B717(Code_Near_Jump)
  FFF1B73C  0567B5FE          bsr.a   sub_FFF06CA3  ; XREF OUT: 0xFFF06CA3:sub_FFF06CA3
  FFF1B740  6108              cmp     #0, r8
  FFF1B742  1F                bne.s   loc_FFF1B749  ; XREF OUT: 0xFFF1B749:loc_FFF1B749
  FFF1B743  58A5              movu.b  [r10], r5
  FFF1B745  6105              cmp     #0, r5
  FFF1B747  2016              beq.b   loc_FFF1B75D  ; XREF OUT: 0xFFF1B75D:loc_FFF1B75D
loc_FFF1B749:
  ; XREF IN: 0xFFF1B742(Code_Near_Jump)
  FFF1B749  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF1B74E  F959011F5A        mov.w   #5A1Fh, 2[r5]
  FFF1B753  F9590100A5        mov.w   #-5B00h, 2[r5]
  FFF1B758  FA54614202        mov.b   #2, 4261h[r5]
loc_FFF1B75D:
  ; XREF IN: 0xFFF1B747(Code_Near_Jump)
  FFF1B75D  6119              cmp     #1, r9
  FFF1B75F  1E                bne.s   loc_FFF1B765  ; XREF OUT: 0xFFF1B765:loc_FFF1B765
  FFF1B760  58A5              movu.b  [r10], r5
  FFF1B762  6105              cmp     #0, r5
  FFF1B764  17                beq.s   loc_FFF1B76B  ; XREF OUT: 0xFFF1B76B:loc_FFF1B76B
loc_FFF1B765:
  ; XREF IN: 0xFFF1B75F(Code_Near_Jump)
  FFF1B765  39DE17            bsr.w   loc_FFF1CF43  ; XREF OUT: 0xFFF1CF43:loc_FFF1CF43
  FFF1B768  3F6A05            rtsd    #14h, r6-r10
loc_FFF1B76B:
  ; XREF IN: 0xFFF1B764(Code_Near_Jump)
  FFF1B76B  393A09            bsr.w   sub_FFF1C0A5  ; XREF OUT: 0xFFF1C0A5:sub_FFF1C0A5
  FFF1B76E  3F6A05            rtsd    #14h, r6-r10
