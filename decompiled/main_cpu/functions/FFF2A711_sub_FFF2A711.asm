; ============================================================================
; Function: sub_FFF2A711
; Address:  0xFFF2A711 - 0xFFF2A90F (size=510 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF07F21 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF1F6E4 (sub_FFF1F69A) [Code_Near_Call]
;   <- 0xFFF1F73E (sub_FFF1F737) [Code_Near_Call]
;   <- 0xFFF22083 (sub_FFF2207E) [Code_Near_Call]
;   <- 0xFFF220D0 (sub_FFF220CB) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF2AB6F (sub_FFF2AB6F) [Code_Near_Call]
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF2B094 (sub_FFF2B094) [Code_Near_Call]
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Call]
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2A690 (sub_FFF2A690) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2AF64 (sub_FFF2AF64) [Code_Near_Call]
;   -> 0xFFF2AE7B (sub_FFF2AE7B) [Code_Near_Call]
;   -> 0xFFF3A919 (sub_FFF3A919) [Code_Near_Call]
; ============================================================================

sub_FFF2A711:
  ; XREF IN: 0xFFF07F21(Code_Near_Call), 0xFFF1F6E4(Code_Near_Call), 0xFFF1F73E(Code_Near_Call), 0xFFF22083(Code_Near_Call), 0xFFF220D0(Code_Near_Call)
  FFF2A711  6E6C              pushm   r6-r12
  FFF2A713  FBC233BF0000      mov.l   #byte_BF33, r12  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF2A719  58C5              movu.b  [r12], r5
  FFF2A71B  EF2B              mov.l   r2, r11
  FFF2A71D  660A              mov.l   #0, r10
  FFF2A71F  6105              cmp     #0, r5
  FFF2A721  200C              beq.b   loc_FFF2A72D  ; XREF OUT: 0xFFF2A72D:loc_FFF2A72D
  FFF2A723  FB5254080000      mov.l   #byte_854, r5  ; XREF OUT: 0x00000854:byte_854
  FFF2A729  595916            movu.b  16h[r5], r9
  FFF2A72C  08                bra.s   loc_FFF2A734  ; XREF OUT: 0xFFF2A734:loc_FFF2A734
loc_FFF2A72D:
  ; XREF IN: 0xFFF2A721(Code_Near_Jump)
  FFF2A72D  5B11              movu.b  r1, r1
  FFF2A72F  394004            bsr.w   sub_FFF2AB6F  ; XREF OUT: 0xFFF2AB6F:sub_FFF2AB6F
  FFF2A732  EF19              mov.l   r1, r9
loc_FFF2A734:
  ; XREF IN: 0xFFF2A72C(Code_Near_Jump)
  FFF2A734  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A73A  F5574A            btst    #7, 4Ah[r5].b
  FFF2A73D  3BCB01            bne.w   loc_FFF2A908  ; XREF OUT: 0xFFF2A908:loc_FFF2A908
  FFF2A740  F457              btst    #7, [r5].b
  FFF2A742  3BC601            bne.w   loc_FFF2A908  ; XREF OUT: 0xFFF2A908:loc_FFF2A908
  FFF2A745  75596A            cmp     #6Ah, r9 ; 'j'
  FFF2A748  2039              beq.b   loc_FFF2A781  ; XREF OUT: 0xFFF2A781:loc_FFF2A781
  FFF2A74A  75596B            cmp     #6Bh, r9 ; 'k'
  FFF2A74D  2034              beq.b   loc_FFF2A781  ; XREF OUT: 0xFFF2A781:loc_FFF2A781
  FFF2A74F  75596C            cmp     #6Ch, r9 ; 'l'
  FFF2A752  16                beq.s   loc_FFF2A758  ; XREF OUT: 0xFFF2A758:loc_FFF2A758
  FFF2A753  75596D            cmp     #6Dh, r9 ; 'm'
  FFF2A756  2151              bne.b   loc_FFF2A7A7  ; XREF OUT: 0xFFF2A7A7:loc_FFF2A7A7
loc_FFF2A758:
  ; XREF IN: 0xFFF2A752(Code_Near_Jump)
  FFF2A758  6627              mov.l   #2, r7
  FFF2A75A  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2A760  EF58              mov.l   r5, r8
loc_FFF2A762:
  ; XREF IN: 0xFFF2A77D(Code_Near_Jump)
  FFF2A762  EC61              mov.l   [r6], r1
  FFF2A764  053E4D01          bsr.a   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF2A768  75511C            cmp     #1Ch, r1
  FFF2A76B  2907              blt.b   loc_FFF2A772  ; XREF OUT: 0xFFF2A772:loc_FFF2A772
  FFF2A76D  75511C            cmp     #1Ch, r1
  FFF2A770  2B04              ble.b   loc_FFF2A774  ; XREF OUT: 0xFFF2A774:loc_FFF2A774
loc_FFF2A772:
  ; XREF IN: 0xFFF2A76B(Code_Near_Jump)
  FFF2A772  661A              mov.l   #1, r10
loc_FFF2A774:
  ; XREF IN: 0xFFF2A770(Code_Near_Jump)
  FFF2A774  F486              btst    #6, [r8].b
  FFF2A776  2031              beq.b   loc_FFF2A7A7  ; XREF OUT: 0xFFF2A7A7:loc_FFF2A7A7
  FFF2A778  716624            add     #24h, r6, r6 ; '$'
  FFF2A77B  6017              sub     #1, r7
  FFF2A77D  21E5              bne.b   loc_FFF2A762  ; XREF OUT: 0xFFF2A762:loc_FFF2A762
  FFF2A77F  2E28              bra.b   loc_FFF2A7A7  ; XREF OUT: 0xFFF2A7A7:loc_FFF2A7A7
loc_FFF2A781:
  ; XREF IN: 0xFFF2A748(Code_Near_Jump), 0xFFF2A74D(Code_Near_Jump)
  FFF2A781  6627              mov.l   #2, r7
  FFF2A783  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2A789  EF58              mov.l   r5, r8
loc_FFF2A78B:
  ; XREF IN: 0xFFF2A7A5(Code_Near_Jump)
  FFF2A78B  EC61              mov.l   [r6], r1
  FFF2A78D  05154D01          bsr.a   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF2A791  755117            cmp     #17h, r1
  FFF2A794  2907              blt.b   loc_FFF2A79B  ; XREF OUT: 0xFFF2A79B:loc_FFF2A79B
  FFF2A796  75511B            cmp     #1Bh, r1
  FFF2A799  2B04              ble.b   loc_FFF2A79D  ; XREF OUT: 0xFFF2A79D:loc_FFF2A79D
loc_FFF2A79B:
  ; XREF IN: 0xFFF2A794(Code_Near_Jump)
  FFF2A79B  661A              mov.l   #1, r10
loc_FFF2A79D:
  ; XREF IN: 0xFFF2A799(Code_Near_Jump)
  FFF2A79D  F486              btst    #6, [r8].b
  FFF2A79F  10                beq.s   loc_FFF2A7A7  ; XREF OUT: 0xFFF2A7A7:loc_FFF2A7A7
  FFF2A7A0  716624            add     #24h, r6, r6 ; '$'
  FFF2A7A3  6017              sub     #1, r7
  FFF2A7A5  21E6              bne.b   loc_FFF2A78B  ; XREF OUT: 0xFFF2A78B:loc_FFF2A78B
loc_FFF2A7A7:
  ; XREF IN: 0xFFF2A756(Code_Near_Jump), 0xFFF2A776(Code_Near_Jump), 0xFFF2A77F(Code_Near_Jump), 0xFFF2A79F(Code_Near_Jump)
  FFF2A7A7  610A              cmp     #0, r10
  FFF2A7A9  3B6101            bne.w   loc_FFF2A90A  ; XREF OUT: 0xFFF2A90A:loc_FFF2A90A
  FFF2A7AC  5BBB              movu.b  r11, r11
  FFF2A7AE  610B              cmp     #0, r11
  FFF2A7B0  3B5A01            bne.w   loc_FFF2A90A  ; XREF OUT: 0xFFF2A90A:loc_FFF2A90A
  FFF2A7B3  58C4              movu.b  [r12], r4
  FFF2A7B5  6104              cmp     #0, r4
  FFF2A7B7  12                beq.s   loc_FFF2A7C1  ; XREF OUT: 0xFFF2A7C1:loc_FFF2A7C1
  FFF2A7B8  FB5254080000      mov.l   #byte_854, r5  ; XREF OUT: 0x00000854:byte_854
  FFF2A7BE  B5DF              movu.b  17h[r5], r7
  FFF2A7C0  0A                bra.s   loc_FFF2A7CA  ; XREF OUT: 0xFFF2A7CA:loc_FFF2A7CA
loc_FFF2A7C1:
  ; XREF IN: 0xFFF2A7B7(Code_Near_Jump)
  FFF2A7C1  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A7C7  59574C            movu.b  4Ch[r5], r7
loc_FFF2A7CA:
  ; XREF IN: 0xFFF2A7C0(Code_Near_Jump)
  FFF2A7CA  EF92              mov.l   r9, r2
  FFF2A7CC  EF71              mov.l   r7, r1
  FFF2A7CE  39C608            bsr.w   sub_FFF2B094  ; XREF OUT: 0xFFF2B094:sub_FFF2B094
  FFF2A7D1  6601              mov.l   #0, r1
  FFF2A7D3  05F72102          bsr.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
  FFF2A7D7  EF91              mov.l   r9, r1
  FFF2A7D9  399408            bsr.w   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF2A7DC  6101              cmp     #0, r1
  FFF2A7DE  2025              beq.b   loc_FFF2A803  ; XREF OUT: 0xFFF2A803:loc_FFF2A803
  FFF2A7E0  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A7E6  F456              btst    #6, [r5].b
  FFF2A7E8  201B              beq.b   loc_FFF2A803  ; XREF OUT: 0xFFF2A803:loc_FFF2A803
  FFF2A7EA  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A7F0  FB124DD50000      mov.l   #byte_D54D, r1  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2A7F6  754349            mov.l   #49h, r3 ; 'I'
  FFF2A7F9  7F8F              smovf
  FFF2A7FB  FB824DD50000      mov.l   #byte_D54D, r8  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2A801  2E4A              bra.b   loc_FFF2A84B  ; XREF OUT: 0xFFF2A84B:loc_FFF2A84B
loc_FFF2A803:
  ; XREF IN: 0xFFF2A7DE(Code_Near_Jump), 0xFFF2A7E8(Code_Near_Jump)
  FFF2A803  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF2A809  FB824DD50000      mov.l   #byte_D54D, r8  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2A80F  5855              movu.b  [r5], r5
  FFF2A811  F08E              bclr    #6, [r8].b
  FFF2A813  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2A819  751524            mul     #24h, r5 ; '$'
  FFF2A81C  4B52              add     r5, r2
  FFF2A81E  FB124ED50000      mov.l   #byte_D54E, r1  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2A824  754324            mov.l   #24h, r3 ; '$'
  FFF2A827  7F8F              smovf
  FFF2A829  EF91              mov.l   r9, r1
  FFF2A82B  394208            bsr.w   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF2A82E  6101              cmp     #0, r1
  FFF2A830  201B              beq.b   loc_FFF2A84B  ; XREF OUT: 0xFFF2A84B:loc_FFF2A84B
  FFF2A832  EF92              mov.l   r9, r2
  FFF2A834  EF71              mov.l   r7, r1
  FFF2A836  390007            bsr.w   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF2A839  6101              cmp     #0, r1
  FFF2A83B  2010              beq.b   loc_FFF2A84B  ; XREF OUT: 0xFFF2A84B:loc_FFF2A84B
  FFF2A83D  FB224ED50000      mov.l   #byte_D54E, r2  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2A843  712124            add     #24h, r2, r1 ; '$'
  FFF2A846  754324            mov.l   #24h, r3 ; '$'
  FFF2A849  7F8F              smovf
loc_FFF2A84B:
  ; XREF IN: 0xFFF2A801(Code_Near_Jump), 0xFFF2A830(Code_Near_Jump), 0xFFF2A83B(Code_Near_Jump)
  FFF2A84B  58C5              movu.b  [r12], r5
  FFF2A84D  6105              cmp     #0, r5
  FFF2A84F  2024              beq.b   loc_FFF2A873  ; XREF OUT: 0xFFF2A873:loc_FFF2A873
  FFF2A851  EF92              mov.l   r9, r2
  FFF2A853  EF71              mov.l   r7, r1
  FFF2A855  39E106            bsr.w   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF2A858  6101              cmp     #0, r1
  FFF2A85A  2019              beq.b   loc_FFF2A873  ; XREF OUT: 0xFFF2A873:loc_FFF2A873
  FFF2A85C  FB1296D50000      mov.l   #byte_D596, r1  ; XREF OUT: 0x0000D596:byte_D596
  FFF2A862  754310            mov.l   #10h, r3
  FFF2A865  754220            mov.l   #20h, r2 ; ' '
  FFF2A868  7F88              sstr.b
  FFF2A86A  FB1296D50000      mov.l   #byte_D596, r1  ; XREF OUT: 0x0000D596:byte_D596
  FFF2A870  3920FE            bsr.w   sub_FFF2A690  ; XREF OUT: 0xFFF2A690:sub_FFF2A690
loc_FFF2A873:
  ; XREF IN: 0xFFF2A84F(Code_Near_Jump), 0xFFF2A85A(Code_Near_Jump)
  FFF2A873  58C5              movu.b  [r12], r5
  FFF2A875  6105              cmp     #0, r5
  FFF2A877  204F              beq.b   loc_FFF2A8C6  ; XREF OUT: 0xFFF2A8C6:loc_FFF2A8C6
  FFF2A879  FB624ED50000      mov.l   #byte_D54E, r6  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2A87F  B765              movu.b  1Ch[r6], r5
  FFF2A881  75257F            and     #7Fh, r5
  FFF2A884  755547            cmp     #47h, r5 ; 'G'
  FFF2A887  213F              bne.b   loc_FFF2A8C6  ; XREF OUT: 0xFFF2A8C6:loc_FFF2A8C6
  FFF2A889  FB22ABC2F9FF      mov.l   #unk_FFF9C2AB, r2  ; XREF OUT: 0xFFF9C2AB:unk_FFF9C2AB
  FFF2A88F  71611D            add     #1Dh, r6, r1
  FFF2A892  6673              mov.l   #7, r3
  FFF2A894  05670D05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2A898  6101              cmp     #0, r1
  FFF2A89A  202C              beq.b   loc_FFF2A8C6  ; XREF OUT: 0xFFF2A8C6:loc_FFF2A8C6
  FFF2A89C  B764              movu.b  1Ch[r6], r4
  FFF2A89E  EF91              mov.l   r9, r1
  FFF2A8A0  76248000          and     #80h, r4
  FFF2A8A4  7854              bset    #5, r4
  FFF2A8A6  8764              mov.b   r4, 1Ch[r6]
  FFF2A8A8  39C507            bsr.w   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF2A8AB  6101              cmp     #0, r1
  FFF2A8AD  2019              beq.b   loc_FFF2A8C6  ; XREF OUT: 0xFFF2A8C6:loc_FFF2A8C6
  FFF2A8AF  EF92              mov.l   r9, r2
  FFF2A8B1  EF71              mov.l   r7, r1
  FFF2A8B3  398306            bsr.w   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF2A8B6  6101              cmp     #0, r1
  FFF2A8B8  200E              beq.b   loc_FFF2A8C6  ; XREF OUT: 0xFFF2A8C6:loc_FFF2A8C6
  FFF2A8BA  596440            movu.b  40h[r6], r4
  FFF2A8BD  76248000          and     #80h, r4
  FFF2A8C1  7854              bset    #5, r4
  FFF2A8C3  C76440            mov.b   r4, 40h[r6]
loc_FFF2A8C6:
  ; XREF IN: 0xFFF2A877(Code_Near_Jump), 0xFFF2A887(Code_Near_Jump), 0xFFF2A89A(Code_Near_Jump), 0xFFF2A8AD(Code_Near_Jump), 0xFFF2A8B8(Code_Near_Jump)
  FFF2A8C6  EF92              mov.l   r9, r2
  FFF2A8C8  EF71              mov.l   r7, r1
  FFF2A8CA  399A06            bsr.w   sub_FFF2AF64  ; XREF OUT: 0xFFF2AF64:sub_FFF2AF64
  FFF2A8CD  6040              sub     #4, sp
  FFF2A8CF  C301              mov.b   r1, 4+var_4[sp]
  FFF2A8D1  EF83              mov.l   r8, r3
  FFF2A8D3  6604              mov.l   #0, r4
  FFF2A8D5  EF92              mov.l   r9, r2
  FFF2A8D7  EF71              mov.l   r7, r1
  FFF2A8D9  39A205            bsr.w   sub_FFF2AE7B  ; XREF OUT: 0xFFF2AE7B:sub_FFF2AE7B
  FFF2A8DC  6240              add     #4, sp
  FFF2A8DE  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2A8E4  594531            movu.b  31h[r4], r5
  FFF2A8E7  6DD5              shll    #1Dh, r5
  FFF2A8E9  69E5              shlr    #1Eh, r5
  FFF2A8EB  5B54              movu.b  r5, r4
  FFF2A8ED  6C14              shll    #1, r4
  FFF2A8EF  714564            add     #64h, r4, r5 ; 'd'
  FFF2A8F2  4759              cmp     r5, r9
  FFF2A8F4  17                beq.s   loc_FFF2A8FB  ; XREF OUT: 0xFFF2A8FB:loc_FFF2A8FB
  FFF2A8F5  714565            add     #65h, r4, r5 ; 'e'
  FFF2A8F8  4759              cmp     r5, r9
  FFF2A8FA  1D                bne.s   loc_FFF2A8FF  ; XREF OUT: 0xFFF2A8FF:loc_FFF2A8FF
loc_FFF2A8FB:
  ; XREF IN: 0xFFF2A8F4(Code_Near_Jump)
  FFF2A8FB  051E0001          bsr.a   sub_FFF3A919  ; XREF OUT: 0xFFF3A919:sub_FFF3A919
loc_FFF2A8FF:
  ; XREF IN: 0xFFF2A8FA(Code_Near_Jump)
  FFF2A8FF  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2A905  F054              bset    #4, [r5].b
  FFF2A907  0B                bra.s   loc_FFF2A90A  ; XREF OUT: 0xFFF2A90A:loc_FFF2A90A
loc_FFF2A908:
  ; XREF IN: 0xFFF2A73D(Code_Near_Jump), 0xFFF2A742(Code_Near_Jump)
  FFF2A908  661A              mov.l   #1, r10
loc_FFF2A90A:
  ; XREF IN: 0xFFF2A7A9(Code_Near_Jump), 0xFFF2A7B0(Code_Near_Jump), 0xFFF2A907(Code_Near_Jump)
  FFF2A90A  EFA1              mov.l   r10, r1
  FFF2A90C  3F6C07            rtsd    #1Ch, r6-r12
