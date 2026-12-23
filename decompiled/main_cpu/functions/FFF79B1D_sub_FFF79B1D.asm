; ============================================================================
; Function: sub_FFF79B1D
; Address:  0xFFF79B1D - 0xFFF79C21 (size=260 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF79CBA (sub_FFF79C3D) [Code_Near_Call]
;   <- 0xFFF79CDC (sub_FFF79C3D) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF79684 (sub_FFF79684) [Code_Near_Call]
;   -> 0xFFF78653 (sub_FFF78653) [Code_Near_Call]
;   -> 0xFFF79AF7 (sub_FFF79AF7) [Code_Near_Call]
;   -> 0xFFF78395 (sub_FFF78395) [Code_Near_Call]
;   -> 0xFFF5E522 (sub_FFF5E522) [Code_Near_Call]
; ============================================================================

sub_FFF79B1D:
  ; XREF IN: 0xFFF79CBA(Code_Near_Call), 0xFFF79CDC(Code_Near_Call)
  FFF79B1D  6E68              pushm   r6-r8
  FFF79B1F  72007CFF          add     #-84h, sp, sp
  FFF79B23  EF27              mov.l   r2, r7
  FFF79B25  EF18              mov.l   r1, r8
  FFF79B27  05DAE2FF          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF79B2B  5B11              movu.b  r1, r1
  FFF79B2D  6101              cmp     #0, r1
  FFF79B2F  2805              bge.b   loc_FFF79B34  ; XREF OUT: 0xFFF79B34:loc_FFF79B34
  FFF79B31  38ED00            bra.w   loc_FFF79C1E  ; XREF OUT: 0xFFF79C1E:loc_FFF79C1E
loc_FFF79B34:
  ; XREF IN: 0xFFF79B2F(Code_Near_Jump)
  FFF79B34  EF02              mov.l   sp, r2
  FFF79B36  054EFBFF          bsr.a   sub_FFF79684  ; XREF OUT: 0xFFF79684:sub_FFF79684
  FFF79B3A  EF16              mov.l   r1, r6
  FFF79B3C  6107              cmp     #0, r7
  FFF79B3E  11                beq.s   loc_FFF79B47  ; XREF OUT: 0xFFF79B47:loc_FFF79B47
  FFF79B3F  6117              cmp     #1, r7
  FFF79B41  3AAF00            beq.w   loc_FFF79BF0  ; XREF OUT: 0xFFF79BF0:loc_FFF79BF0
  FFF79B44  38D800            bra.w   loc_FFF79C1C  ; XREF OUT: 0xFFF79C1C:loc_FFF79C1C
loc_FFF79B47:
  ; XREF IN: 0xFFF79B3E(Code_Near_Jump)
  FFF79B47  6106              cmp     #0, r6
  FFF79B49  2112              bne.b   loc_FFF79B5B  ; XREF OUT: 0xFFF79B5B:loc_FFF79B5B
  FFF79B4B  6612              mov.l   #1, r2
  FFF79B4D  EF81              mov.l   r8, r1
  FFF79B4F  0504EBFF          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF79B53  711600            add     #0, r1, r6
  FFF79B56  200C              beq.b   loc_FFF79B62  ; XREF OUT: 0xFFF79B62:loc_FFF79B62
  FFF79B58  388D00            bra.w   loc_FFF79BE5  ; XREF OUT: 0xFFF79BE5:loc_FFF79BE5
loc_FFF79B5B:
  ; XREF IN: 0xFFF79B49(Code_Near_Jump)
  FFF79B5B  7606FAB9          cmp     #-4606h, r6
  FFF79B5F  3B8600            bne.w   loc_FFF79BE5  ; XREF OUT: 0xFFF79BE5:loc_FFF79BE5
loc_FFF79B62:
  ; XREF IN: 0xFFF79B56(Code_Near_Jump)
  FFF79B62  3995FF            bsr.w   sub_FFF79AF7  ; XREF OUT: 0xFFF79AF7:sub_FFF79AF7
  FFF79B65  EF16              mov.l   r1, r6
  FFF79B67  6101              cmp     #0, r1
  FFF79B69  16                beq.s   loc_FFF79B6F  ; XREF OUT: 0xFFF79B6F:loc_FFF79B6F
  FFF79B6A  398DFF            bsr.w   sub_FFF79AF7  ; XREF OUT: 0xFFF79AF7:sub_FFF79AF7
  FFF79B6D  EF16              mov.l   r1, r6
loc_FFF79B6F:
  ; XREF IN: 0xFFF79B69(Code_Near_Jump)
  FFF79B6F  6106              cmp     #0, r6
  FFF79B71  2174              bne.b   loc_FFF79BE5  ; XREF OUT: 0xFFF79BE5:loc_FFF79BE5
  FFF79B73  FB42F42B0000      mov.l   #byte_2BF4, r4  ; XREF OUT: 0x00002BF4:byte_2BF4
  FFF79B79  B04D              movu.b  1[r4], r5
  FFF79B7B  754724            mov.l   #24h, r7 ; '$'
  FFF79B7E  6105              cmp     #0, r5
  FFF79B80  14                beq.s   loc_FFF79B84  ; XREF OUT: 0xFFF79B84:loc_FFF79B84
  FFF79B81  754725            mov.l   #25h, r7 ; '%'
loc_FFF79B84:
  ; XREF IN: 0xFFF79B80(Code_Near_Jump)
  FFF79B84  FB3207FAF9FF      mov.l   #unk_FFF9FA07, r3  ; XREF OUT: 0xFFF9FA07:unk_FFF9FA07
  FFF79B8A  FB2204FAF9FF      mov.l   #unk_FFF9FA04, r2  ; XREF OUT: 0xFFF9FA04:unk_FFF9FA04
  FFF79B90  EF81              mov.l   r8, r1
  FFF79B92  EF74              mov.l   r7, r4
  FFF79B94  0501E8FF          bsr.a   sub_FFF78395  ; XREF OUT: 0xFFF78395:sub_FFF78395
  FFF79B98  EF16              mov.l   r1, r6
  FFF79B9A  7601FBB9          cmp     #-4605h, r1
  FFF79B9E  211A              bne.b   loc_FFF79BB8  ; XREF OUT: 0xFFF79BB8:loc_FFF79BB8
  FFF79BA0  7817              bset    #1, r7
  FFF79BA2  EF74              mov.l   r7, r4
  FFF79BA4  FB3207FAF9FF      mov.l   #unk_FFF9FA07, r3  ; XREF OUT: 0xFFF9FA07:unk_FFF9FA07
  FFF79BAA  FB2204FAF9FF      mov.l   #unk_FFF9FA04, r2  ; XREF OUT: 0xFFF9FA04:unk_FFF9FA04
  FFF79BB0  EF81              mov.l   r8, r1
  FFF79BB2  05E3E7FF          bsr.a   sub_FFF78395  ; XREF OUT: 0xFFF78395:sub_FFF78395
  FFF79BB6  EF16              mov.l   r1, r6
loc_FFF79BB8:
  ; XREF IN: 0xFFF79B9E(Code_Near_Jump)
  FFF79BB8  6106              cmp     #0, r6
  FFF79BBA  212B              bne.b   loc_FFF79BE5  ; XREF OUT: 0xFFF79BE5:loc_FFF79BE5
  FFF79BBC  FB42251A0100      mov.l   #byte_11A25, r4  ; XREF OUT: 0x00011A25:byte_11A25
  FFF79BC2  F84403            mov.b   #3, [r4]
  FFF79BC5  6613              mov.l   #1, r3
  FFF79BC7  FB4208160100      mov.l   #byte_11608, r4  ; XREF OUT: 0x00011608:byte_11608
  FFF79BCD  72018000          add     #84h+var_4, sp, r1
  FFF79BD1  7542FF            mov.l   #-1, r2
  FFF79BD4  C343              mov.b   r3, [r4]
  FFF79BD6  054C49FE          bsr.a   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF79BDA  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF79BE0  F84601            mov.l   #1, [r4]
  FFF79BE3  2E39              bra.b   loc_FFF79C1C  ; XREF OUT: 0xFFF79C1C:loc_FFF79C1C
loc_FFF79BE5:
  ; XREF IN: 0xFFF79B58(Code_Near_Jump), 0xFFF79B5F(Code_Near_Jump), 0xFFF79B71(Code_Near_Jump), 0xFFF79BBA(Code_Near_Jump)
  FFF79BE5  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF79BEB  F846FF            mov.l   #-1, [r4]
  FFF79BEE  2E2E              bra.b   loc_FFF79C1C  ; XREF OUT: 0xFFF79C1C:loc_FFF79C1C
loc_FFF79BF0:
  ; XREF IN: 0xFFF79B41(Code_Near_Jump)
  FFF79BF0  6602              mov.l   #0, r2
  FFF79BF2  EF81              mov.l   r8, r1
  FFF79BF4  055FEAFF          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF79BF8  711600            add     #0, r1, r6
  FFF79BFB  200C              beq.b   loc_FFF79C07  ; XREF OUT: 0xFFF79C07:loc_FFF79C07
  FFF79BFD  6612              mov.l   #1, r2
  FFF79BFF  EF81              mov.l   r8, r1
  FFF79C01  0552EAFF          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF79C05  EF16              mov.l   r1, r6
loc_FFF79C07:
  ; XREF IN: 0xFFF79BFB(Code_Near_Jump)
  FFF79C07  FB12F42B0000      mov.l   #byte_2BF4, r1  ; XREF OUT: 0x00002BF4:byte_2BF4
  FFF79C0D  66C3              mov.l   #0Ch, r3
  FFF79C0F  6602              mov.l   #0, r2
  FFF79C11  7F88              sstr.b
  FFF79C13  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF79C19  F84600            mov.l   #0, [r4]
loc_FFF79C1C:
  ; XREF IN: 0xFFF79B44(Code_Near_Jump), 0xFFF79BE3(Code_Near_Jump), 0xFFF79BEE(Code_Near_Jump)
  FFF79C1C  EF61              mov.l   r6, r1
loc_FFF79C1E:
  ; XREF IN: 0xFFF79B31(Code_Near_Jump)
  FFF79C1E  3F6824            rtsd    #90h, r6-r8
