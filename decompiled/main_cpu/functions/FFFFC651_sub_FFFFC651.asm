; ============================================================================
; Function: sub_FFFFC651
; Address:  0xFFFFC651 - 0xFFFFC7EC (size=411 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFC5C4 (boot_reset) [Code_Near_Call]
; Callees (9):
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Call]
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Call]
;   -> 0xFFFFC18B (sub_FFFFC18B) [Code_Near_Call]
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFFFC5D3 (boot_reset) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC7EC (sub_FFFFC7EC) [Code_Near_Call]
;   -> 0xFFFFC14C (sub_FFFFC14C) [Code_Near_Call]
;   -> 0xFFFFC83B (sub_FFFFC83B) [Code_Near_Call]
; ============================================================================

sub_FFFFC651:
  ; XREF IN: 0xFFFFC5C4(Code_Near_Call)
  FFFFC651  7100E4            add     #-1Ch, sp, sp
  FFFFC654  6605              mov.l   #0, r5
  FFFFC656  C305              mov.b   r5, 1Ch+var_1C[sp]
  FFFFC658  FB7E000008        mov.l   #SYSTEM_BASE, r7  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFFFC65D  8105              mov.b   r5, 1Ch+var_18[sp]
  FFFFC65F  9105              mov.w   r5, 1Ch+var_14[sp]
  FFFFC661  8305              mov.b   r5, 1Ch+var_10[sp]
  FFFFC663  A97D              mov.l   14h[r7], r5
  FFFFC665  FB6E488208        mov.l   #SCI1_BASE, r6  ; XREF OUT: 0x00088248:SCI1_BASE
  FFFFC66A  7BE5              bclr    #1Eh, r5
  FFFFC66C  A17D              mov.l   r5, 14h[r7]
  FFFFC66E  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFFFC673  3C6200            mov.b   #0, 2[r6]
  FFFFC676  F15560            bset    #5, 60h[r5].b
  FFFFC679  3C6200            mov.b   #0, 2[r6]
  FFFFC67C  C5600510          mov.b   5[r6], 1Ch+var_C[sp]
  FFFFC680  FD6A03            mvfc    psw, r3
  FFFFC683  6605              mov.l   #0, r5
  FFFFC685  7D03              btst    #10h, r3
  FFFFC687  13                beq.s   loc_FFFFC68A  ; XREF OUT: 0xFFFFC68A:loc_FFFFC68A
  FFFFC688  6615              mov.l   #1, r5
loc_FFFFC68A:
  ; XREF IN: 0xFFFFC687(Code_Near_Jump)
  FFFFC68A  8505              mov.b   r5, 1Ch+var_8[sp]
  FFFFC68C  7FB8              clrpsw  i
loc_FFFFC68E:
  ; XREF IN: 0xFFFFC693(Code_Near_Jump)
  FFFFC68E  FD6A05            mvfc    psw, r5
  FFFFC691  7D05              btst    #10h, r5
  FFFFC693  21FB              bne.b   loc_FFFFC68E  ; XREF OUT: 0xFFFFC68E:loc_FFFFC68E
  FFFFC695  B165              movu.b  4[r6], r5
  FFFFC697  FD74C538          tst     #38h, r5 ; '8'
  FFFFC69B  2012              beq.b   loc_FFFFC6AD  ; XREF OUT: 0xFFFFC6AD:loc_FFFFC6AD
  FFFFC69D  B165              movu.b  4[r6], r5
  FFFFC69F  7625C700          and     #0C7h, r5
  FFFFC6A3  8165              mov.b   r5, 4[r6]
loc_FFFFC6A5:
  ; XREF IN: 0xFFFFC6AB(Code_Near_Jump)
  FFFFC6A5  B165              movu.b  4[r6], r5
  FFFFC6A7  FD74C538          tst     #38h, r5 ; '8'
  FFFFC6AB  21FA              bne.b   loc_FFFFC6A5  ; XREF OUT: 0xFFFFC6A5:loc_FFFFC6A5
loc_FFFFC6AD:
  ; XREF IN: 0xFFFFC69B(Code_Near_Jump)
  FFFFC6AD  B505              movu.b  1Ch+var_8[sp], r5
  FFFFC6AF  6105              cmp     #0, r5
  FFFFC6B1  13                beq.s   loc_FFFFC6B4  ; XREF OUT: 0xFFFFC6B4:loc_FFFFC6B4
  FFFFC6B2  7FA8              setpsw  i
loc_FFFFC6B4:
  ; XREF IN: 0xFFFFC6B1(Code_Near_Jump)
  FFFFC6B4  6611              mov.l   #1, r1
  FFFFC6B6  F86400            mov.b   #0, [r6]
  FFFFC6B9  3C66F2            mov.b   #-0Eh, 6[r6]
  FFFFC6BC  3C6710            mov.b   #10h, 7[r6]
  FFFFC6BF  3C614F            mov.b   #4Fh, 1[r6] ; 'O'
  FFFFC6C2  3972FA            bsr.w   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFFFC6C5  FB1A9001          mov.l   #190h, r1
  FFFFC6C9  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFFFC6CC  3968FA            bsr.w   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFFFC6CF  7541FE            mov.l   #-2, r1
  FFFFC6D2  395C01            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC6D5  6603              mov.l   #0, r3
  FFFFC6D7  713604            add     #4, r3, r6
  FFFFC6DA  4336              sub     r3, r6
  FFFFC6DC  FDA861            shar    #8, r6, r1
  FFFFC6DF  5B11              movu.b  r1, r1
  FFFFC6E1  394D01            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC6E4  5B61              movu.b  r6, r1
  FFFFC6E6  394801            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC6E9  754180            mov.l   #-80h, r1
  FFFFC6EC  394201            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC6EF  754180            mov.l   #-80h, r1
  FFFFC6F2  393C01            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC6F5  754180            mov.l   #-80h, r1
  FFFFC6F8  393601            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC6FB  7541FD            mov.l   #-3, r1
  FFFFC6FE  393001            bsr.w   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFFFC701  A97D              mov.l   14h[r7], r5
  FFFFC703  FB6E508208        mov.l   #SCI2_BASE, r6  ; XREF OUT: 0x00088250:SCI2_BASE
  FFFFC708  7BD5              bclr    #1Dh, r5
  FFFFC70A  A17D              mov.l   r5, 14h[r7]
  FFFFC70C  6602              mov.l   #0, r2
  FFFFC70E  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFFFC713  80E2              mov.b   r2, 2[r6]
  FFFFC715  F15260            bset    #2, 60h[r5].b
  FFFFC718  80E2              mov.b   r2, 2[r6]
  FFFFC71A  C5600510          mov.b   5[r6], 1Ch+var_C[sp]
  FFFFC71E  FD6A03            mvfc    psw, r3
  FFFFC721  EF25              mov.l   r2, r5
  FFFFC723  7D03              btst    #10h, r3
  FFFFC725  13                beq.s   loc_FFFFC728  ; XREF OUT: 0xFFFFC728:loc_FFFFC728
  FFFFC726  6615              mov.l   #1, r5
loc_FFFFC728:
  ; XREF IN: 0xFFFFC725(Code_Near_Jump)
  FFFFC728  8605              mov.b   r5, 1Ch+var_4[sp]
  FFFFC72A  7FB8              clrpsw  i
loc_FFFFC72C:
  ; XREF IN: 0xFFFFC731(Code_Near_Jump)
  FFFFC72C  FD6A05            mvfc    psw, r5
  FFFFC72F  7D05              btst    #10h, r5
  FFFFC731  21FB              bne.b   loc_FFFFC72C  ; XREF OUT: 0xFFFFC72C:loc_FFFFC72C
  FFFFC733  B165              movu.b  4[r6], r5
  FFFFC735  FD74C538          tst     #38h, r5 ; '8'
  FFFFC739  2012              beq.b   loc_FFFFC74B  ; XREF OUT: 0xFFFFC74B:loc_FFFFC74B
  FFFFC73B  B165              movu.b  4[r6], r5
  FFFFC73D  7625C700          and     #0C7h, r5
  FFFFC741  8165              mov.b   r5, 4[r6]
loc_FFFFC743:
  ; XREF IN: 0xFFFFC749(Code_Near_Jump)
  FFFFC743  B165              movu.b  4[r6], r5
  FFFFC745  FD74C538          tst     #38h, r5 ; '8'
  FFFFC749  21FA              bne.b   loc_FFFFC743  ; XREF OUT: 0xFFFFC743:loc_FFFFC743
loc_FFFFC74B:
  ; XREF IN: 0xFFFFC739(Code_Near_Jump)
  FFFFC74B  B605              movu.b  1Ch+var_4[sp], r5
  FFFFC74D  6105              cmp     #0, r5
  FFFFC74F  13                beq.s   loc_FFFFC752  ; XREF OUT: 0xFFFFC752:loc_FFFFC752
  FFFFC750  7FA8              setpsw  i
loc_FFFFC752:
  ; XREF IN: 0xFFFFC74F(Code_Near_Jump)
  FFFFC752  6611              mov.l   #1, r1
  FFFFC754  F86400            mov.b   #0, [r6]
  FFFFC757  3C66F2            mov.b   #-0Eh, 6[r6]
  FFFFC75A  3C6710            mov.b   #10h, 7[r6]
  FFFFC75D  3C614F            mov.b   #4Fh, 1[r6] ; 'O'
  FFFFC760  39D4F9            bsr.w   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFFFC763  3C6230            mov.b   #30h, 2[r6] ; '0'
loc_FFFFC766:
  ; XREF IN: 0xFFFFC7CD(Code_Near_Jump)
  FFFFC766  3925FA            bsr.w   sub_FFFFC18B  ; XREF OUT: 0xFFFFC18B:sub_FFFFC18B
  FFFFC769  B105              movu.b  1Ch+var_18[sp], r5
  FFFFC76B  6105              cmp     #0, r5
  FFFFC76D  2155              bne.b   loc_FFFFC7C2  ; XREF OUT: 0xFFFFC7C2:loc_FFFFC7C2
  FFFFC76F  EF01              mov.l   sp, r1
  FFFFC771  39B5FA            bsr.w   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFFFC774  6101              cmp     #0, r1
  FFFFC776  2128              bne.b   loc_FFFFC79E  ; XREF OUT: 0xFFFFC79E:loc_FFFFC79E
  FFFFC778  5805              movu.b  1Ch+var_1C[sp], r5
  FFFFC77A  6155              cmp     #5, r5
  FFFFC77C  16                beq.s   loc_FFFFC782  ; XREF OUT: 0xFFFFC782:loc_FFFFC782
  FFFFC77D  6105              cmp     #0, r5
  FFFFC77F  10                beq.s   loc_FFFFC787  ; XREF OUT: 0xFFFFC787:loc_FFFFC787
  FFFFC780  2E1E              bra.b   loc_FFFFC79E  ; XREF OUT: 0xFFFFC79E:loc_FFFFC79E
loc_FFFFC782:
  ; XREF IN: 0xFFFFC77C(Code_Near_Jump)
  FFFFC782  3951FE            bsr.w   loc_FFFFC5D3  ; XREF OUT: 0xFFFFC5D3:loc_FFFFC5D3
  FFFFC785  2E19              bra.b   loc_FFFFC79E  ; XREF OUT: 0xFFFFC79E:loc_FFFFC79E
loc_FFFFC787:
  ; XREF IN: 0xFFFFC77F(Code_Near_Jump)
  FFFFC787  7FB8              clrpsw  i
loc_FFFFC789:
  ; XREF IN: 0xFFFFC78E(Code_Near_Jump)
  FFFFC789  FD6A05            mvfc    psw, r5
  FFFFC78C  7D05              btst    #10h, r5
  FFFFC78E  21FB              bne.b   loc_FFFFC789  ; XREF OUT: 0xFFFFC789:loc_FFFFC789
  FFFFC790  7541AA            mov.l   #-56h, r1
  FFFFC793  39EDFA            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC796  395600            bsr.w   sub_FFFFC7EC  ; XREF OUT: 0xFFFFC7EC:sub_FFFFC7EC
  FFFFC799  7FA8              setpsw  i
  FFFFC79B  3C0401            mov.b   #1, 1Ch+var_18[sp]
loc_FFFFC79E:
  ; XREF IN: 0xFFFFC776(Code_Near_Jump), 0xFFFFC780(Code_Near_Jump), 0xFFFFC785(Code_Near_Jump)
  FFFFC79E  754164            mov.l   #64h, r1 ; 'd'
  FFFFC7A1  39ABF9            bsr.w   sub_FFFFC14C  ; XREF OUT: 0xFFFFC14C:sub_FFFFC14C
  FFFFC7A4  B905              movu.w  1Ch+var_14[sp], r5
  FFFFC7A6  6215              add     #1, r5
  FFFFC7A8  9105              mov.w   r5, 1Ch+var_14[sp]
  FFFFC7AA  5F55              movu.w  r5, r5
  FFFFC7AC  76050429          cmp     #2904h, r5
  FFFFC7B0  2112              bne.b   loc_FFFFC7C2  ; XREF OUT: 0xFFFFC7C2:loc_FFFFC7C2
  FFFFC7B2  B301              movu.b  1Ch+var_10[sp], r1
  FFFFC7B4  3D0400            mov.w   #0, 1Ch+var_14[sp]
  FFFFC7B7  7E01              not     r1
  FFFFC7B9  76218000          and     #80h, r1
  FFFFC7BD  8301              mov.b   r1, 1Ch+var_10[sp]
  FFFFC7BF  397C00            bsr.w   sub_FFFFC83B  ; XREF OUT: 0xFFFFC83B:sub_FFFFC83B
loc_FFFFC7C2:
  ; XREF IN: 0xFFFFC76D(Code_Near_Jump), 0xFFFFC7B0(Code_Near_Jump)
  FFFFC7C2  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFFFC7C7  F55440            btst    #4, 40h[r5].b
  FFFFC7CA  FCDB52            scgeu.l r5
  FFFFC7CD  2199              bne.b   loc_FFFFC766  ; XREF OUT: 0xFFFFC766:loc_FFFFC766
  FFFFC7CF  7FB8              clrpsw  i
loc_FFFFC7D1:
  ; XREF IN: 0xFFFFC7D6(Code_Near_Jump)
  FFFFC7D1  FD6A05            mvfc    psw, r5
  FFFFC7D4  7D05              btst    #10h, r5
  FFFFC7D6  21FB              bne.b   loc_FFFFC7D1  ; XREF OUT: 0xFFFFC7D1:loc_FFFFC7D1
  FFFFC7D8  FA791440FFA5      mov.w   #-5A01h, 8028h[r7]
  FFFFC7DE  FA791440FE5A      mov.w   #5AFEh, 8028h[r7]
  FFFFC7E4  FA7915405F5A      mov.w   #5A5Fh, 802Ah[r7]
loc_FFFFC7EA:
  ; XREF IN: 0xFFFFC7EA(Code_Near_Jump)
  FFFFC7EA  2E00              bra.b   loc_FFFFC7EA  ; XREF OUT: 0xFFFFC7EA:loc_FFFFC7EA
