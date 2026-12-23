; ============================================================================
; Function: sub_FFF4E38A
; Address:  0xFFF4E38A - 0xFFF4E3C5 (size=351 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF44399 (sub_FFF44368) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4E0D0 (sub_FFF4E0D0) [Code_Near_Call]
;   -> 0xFFF4E096 (sub_FFF4E096) [Code_Near_Call]
;   -> 0xFFF4F2FB (sub_FFF4F2FB) [Code_Near_Call]
;   -> 0xFFF11A7B (sub_FFF11A7B) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4E101 (sub_FFF4E101) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EED0: '        '
; ============================================================================

; --- Chunk 0xFFF4E38A..0xFFF4E3C5 ---
sub_FFF4E38A:
  ; XREF IN: 0xFFF44399(Code_Near_Call)
  FFF4E38A  FB2210EA0000      mov.l   #byte_EA10, r2  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF4E390  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF4E396  6683              mov.l   #8, r3
  FFF4E398  0563D202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E39C  6101              cmp     #0, r1
  FFF4E39E  2126              bne.b   loc_FFF4E3C4  ; XREF OUT: 0xFFF4E3C4:loc_FFF4E3C4
  FFF4E3A0  FB22D0EEF9FF      mov.l   #asc_FFF9EED0, r2; "        "  ; XREF OUT: 0xFFF9EED0:asc_FFF9EED0
  FFF4E3A6  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF4E3AC  6683              mov.l   #8, r3
  FFF4E3AE  054DD202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E3B2  6101              cmp     #0, r1
  FFF4E3B4  2010              beq.b   loc_FFF4E3C4  ; XREF OUT: 0xFFF4E3C4:loc_FFF4E3C4
  FFF4E3B6  057E05FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4E3BA  055806FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4E3BE  3943FD            bsr.w   sub_FFF4E101  ; XREF OUT: 0xFFF4E101:sub_FFF4E101
  FFF4E3C1  38A5FE            bra.w   loc_FFF4E266  ; XREF OUT: 0xFFF4E266:loc_FFF4E266
loc_FFF4E3C4:
  ; XREF IN: 0xFFF4E39E(Code_Near_Jump), 0xFFF4E3B4(Code_Near_Jump)
  FFF4E3C4  02                rts
; --- Chunk 0xFFF4E266..0xFFF4E38A ---
loc_FFF4E266:
  ; XREF IN: 0xFFF4E3C1(Code_Near_Jump)
  FFF4E266  6E68              pushm   r6-r8
  FFF4E268  6080              sub     #8, sp
  FFF4E26A  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4E270  5A45B105          movu.b  5B1h[r4], r5
  FFF4E274  6105              cmp     #0, r5
  FFF4E276  3B1101            bne.w   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E279  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4E27F  59458C            movu.b  8Ch[r4], r5
  FFF4E282  6105              cmp     #0, r5
  FFF4E284  3A0301            beq.w   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E287  FB82CFC00000      mov.l   #byte_C0CF, r8  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4E28D  5D8505            movu.w  0Ah[r8], r5
  FFF4E290  7555BC            cmp     #-44h, r5
  FFF4E293  3AF400            beq.w   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E296  7555BD            cmp     #-43h, r5
  FFF4E299  3AEE00            beq.w   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E29C  755585            cmp     #-7Bh, r5
  FFF4E29F  3AE800            beq.w   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E2A2  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF4E2A8  5845              movu.b  [r4], r5
  FFF4E2AA  6475              and     #7, r5
  FFF4E2AC  6115              cmp     #1, r5
  FFF4E2AE  3BD900            bne.w   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E2B1  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4E2B7  EF01              mov.l   sp, r1
  FFF4E2B9  05B49800          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4E2BD  B18D              movu.b  14h+var_D[sp], r5
  FFF4E2BF  6606              mov.l   #0, r6
  FFF4E2C1  755541            cmp     #41h, r5 ; 'A'
  FFF4E2C4  16                beq.s   loc_FFF4E2CA  ; XREF OUT: 0xFFF4E2CA:loc_FFF4E2CA
  FFF4E2C5  755520            cmp     #20h, r5 ; ' '
  FFF4E2C8  2114              bne.b   loc_FFF4E2DC  ; XREF OUT: 0xFFF4E2DC:loc_FFF4E2DC
loc_FFF4E2CA:
  ; XREF IN: 0xFFF4E2C4(Code_Near_Jump)
  FFF4E2CA  FB7208EA0000      mov.l   #byte_EA08, r7  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF4E2D0  B1FD              movu.b  7[r7], r5
  FFF4E2D2  755541            cmp     #41h, r5 ; 'A'
  FFF4E2D5  201D              beq.b   loc_FFF4E2F2  ; XREF OUT: 0xFFF4E2F2:loc_FFF4E2F2
  FFF4E2D7  755520            cmp     #20h, r5 ; ' '
  FFF4E2DA  2018              beq.b   loc_FFF4E2F2  ; XREF OUT: 0xFFF4E2F2:loc_FFF4E2F2
loc_FFF4E2DC:
  ; XREF IN: 0xFFF4E2C8(Code_Near_Jump)
  FFF4E2DC  FB2208EA0000      mov.l   #byte_EA08, r2  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF4E2E2  EF01              mov.l   sp, r1
  FFF4E2E4  6683              mov.l   #8, r3
  FFF4E2E6  EF27              mov.l   r2, r7
  FFF4E2E8  0513D302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E2EC  6101              cmp     #0, r1
  FFF4E2EE  2112              bne.b   loc_FFF4E300  ; XREF OUT: 0xFFF4E300:loc_FFF4E300
  FFF4E2F0  2E3E              bra.b   loc_FFF4E32E  ; XREF OUT: 0xFFF4E32E:loc_FFF4E32E
loc_FFF4E2F2:
  ; XREF IN: 0xFFF4E2D5(Code_Near_Jump), 0xFFF4E2DA(Code_Near_Jump)
  FFF4E2F2  EF72              mov.l   r7, r2
  FFF4E2F4  EF01              mov.l   sp, r1
  FFF4E2F6  6673              mov.l   #7, r3
  FFF4E2F8  0503D302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E2FC  6101              cmp     #0, r1
  FFF4E2FE  2030              beq.b   loc_FFF4E32E  ; XREF OUT: 0xFFF4E32E:loc_FFF4E32E
loc_FFF4E300:
  ; XREF IN: 0xFFF4E2EE(Code_Near_Jump)
  FFF4E300  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4E306  FB12D7D50000      mov.l   #byte_D5D7, r1  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4E30C  6673              mov.l   #7, r3
  FFF4E30E  05EDD202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E312  6101              cmp     #0, r1
  FFF4E314  210D              bne.b   loc_FFF4E321  ; XREF OUT: 0xFFF4E321:loc_FFF4E321
  FFF4E316  EF72              mov.l   r7, r2
  FFF4E318  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E31E  39B2FD            bsr.w   sub_FFF4E0D0  ; XREF OUT: 0xFFF4E0D0:sub_FFF4E0D0
loc_FFF4E321:
  ; XREF IN: 0xFFF4E314(Code_Near_Jump)
  FFF4E321  EF72              mov.l   r7, r2
  FFF4E323  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E329  396DFD            bsr.w   sub_FFF4E096  ; XREF OUT: 0xFFF4E096:sub_FFF4E096
  FFF4E32C  6616              mov.l   #1, r6
loc_FFF4E32E:
  ; XREF IN: 0xFFF4E2F0(Code_Near_Jump), 0xFFF4E2FE(Code_Near_Jump)
  FFF4E32E  FB7200EA0000      mov.l   #byte_EA00, r7  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF4E334  B1FD              movu.b  7[r7], r5
  FFF4E336  755547            cmp     #47h, r5 ; 'G'
  FFF4E339  2129              bne.b   loc_FFF4E362  ; XREF OUT: 0xFFF4E362:loc_FFF4E362
  FFF4E33B  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4E341  EF01              mov.l   sp, r1
  FFF4E343  052A9800          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4E347  EF72              mov.l   r7, r2
  FFF4E349  EF01              mov.l   sp, r1
  FFF4E34B  6683              mov.l   #8, r3
  FFF4E34D  05AED202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E351  6101              cmp     #0, r1
  FFF4E353  200F              beq.b   loc_FFF4E362  ; XREF OUT: 0xFFF4E362:loc_FFF4E362
  FFF4E355  EF72              mov.l   r7, r2
  FFF4E357  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E35D  3973FD            bsr.w   sub_FFF4E0D0  ; XREF OUT: 0xFFF4E0D0:sub_FFF4E0D0
  FFF4E360  6616              mov.l   #1, r6
loc_FFF4E362:
  ; XREF IN: 0xFFF4E339(Code_Near_Jump), 0xFFF4E353(Code_Near_Jump)
  FFF4E362  6106              cmp     #0, r6
  FFF4E364  2023              beq.b   loc_FFF4E387  ; XREF OUT: 0xFFF4E387:loc_FFF4E387
  FFF4E366  05950F00          bsr.a   sub_FFF4F2FB  ; XREF OUT: 0xFFF4F2FB:sub_FFF4F2FB
  FFF4E36A  5D8505            movu.w  0Ah[r8], r5
  FFF4E36D  755583            cmp     #-7Dh, r5
  FFF4E370  19                bne.s   loc_FFF4E379  ; XREF OUT: 0xFFF4E379:loc_FFF4E379
  FFF4E371  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4E377  F054              bset    #4, [r5].b
loc_FFF4E379:
  ; XREF IN: 0xFFF4E370(Code_Near_Jump)
  FFF4E379  6602              mov.l   #0, r2
  FFF4E37B  6641              mov.l   #4, r1
  FFF4E37D  05FE36FC          bsr.a   sub_FFF11A7B  ; XREF OUT: 0xFFF11A7B:sub_FFF11A7B
  FFF4E381  6631              mov.l   #3, r1
  FFF4E383  054D78FB          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF4E387:
  ; XREF IN: 0xFFF4E276(Code_Near_Jump), 0xFFF4E284(Code_Near_Jump), 0xFFF4E293(Code_Near_Jump), 0xFFF4E299(Code_Near_Jump), 0xFFF4E29F(Code_Near_Jump), 0xFFF4E2AE(Code_Near_Jump), 0xFFF4E364(Code_Near_Jump)
  FFF4E387  3F6805            rtsd    #14h, r6-r8
