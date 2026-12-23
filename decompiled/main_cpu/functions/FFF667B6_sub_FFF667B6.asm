; ============================================================================
; Function: sub_FFF667B6
; Address:  0xFFF667B6 - 0xFFF6690C (size=342 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF66D13 (sub_FFF66CAF) [Code_Near_Call]
;   <- 0xFFF66DFC (sub_FFF66E0D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5CB18 (sub_FFF5CB18) [Code_Near_Call]
;   -> 0xFFF65D26 (sub_FFF65D26) [Code_Near_Call]
; ============================================================================

sub_FFF667B6:
  ; XREF IN: 0xFFF66D13(Code_Near_Call), 0xFFF66DFC(Code_Near_Call)
  FFF667B6  6E6A              pushm   r6-r10
  FFF667B8  7100F0            add     #-10h, sp, sp
  FFF667BB  FBF2F0200000      mov.l   #byte_20F0, r15  ; XREF OUT: 0x000020F0:byte_20F0
  FFF667C1  59F509            movu.b  9[r15], r5
  FFF667C4  EF19              mov.l   r1, r9
  FFF667C6  EF2A              mov.l   r2, r10
  FFF667C8  EF51              mov.l   r5, r1
  FFF667CA  7555FF            cmp     #-1, r5
  FFF667CD  213F              bne.b   loc_FFF6680C  ; XREF OUT: 0xFFF6680C:loc_FFF6680C
  FFF667CF  6604              mov.l   #0, r4
  FFF667D1  EF41              mov.l   r4, r1
  FFF667D3  EF43              mov.l   r4, r3
loc_FFF667D5:
  ; XREF IN: 0xFFF667E4(Code_Near_Jump), 0xFFF667EC(Code_Near_Jump)
  FFF667D5  FEC4F5            movu.b  [r4, r15], r5
  FFF667D8  4735              cmp     r3, r5
  FFF667DA  210C              bne.b   loc_FFF667E6  ; XREF OUT: 0xFFF667E6:loc_FFF667E6
  FFF667DC  6211              add     #1, r1
  FFF667DE  5B11              movu.b  r1, r1
  FFF667E0  EF13              mov.l   r1, r3
  FFF667E2  6604              mov.l   #0, r4
  FFF667E4  2EF1              bra.b   loc_FFF667D5  ; XREF OUT: 0xFFF667D5:loc_FFF667D5
loc_FFF667E6:
  ; XREF IN: 0xFFF667DA(Code_Near_Jump)
  FFF667E6  6214              add     #1, r4
  FFF667E8  5B44              movu.b  r4, r4
  FFF667EA  61A4              cmp     #0Ah, r4
  FFF667EC  29E9              blt.b   loc_FFF667D5  ; XREF OUT: 0xFFF667D5:loc_FFF667D5
  FFF667EE  6604              mov.l   #0, r4
  FFF667F0  EF42              mov.l   r4, r2
  FFF667F2  EFF3              mov.l   r15, r3
loc_FFF667F4:
  ; XREF IN: 0xFFF66805(Code_Near_Jump)
  FFF667F4  5835              movu.b  [r3], r5
  FFF667F6  7555FF            cmp     #-1, r5
  FFF667F9  200E              beq.b   loc_FFF66807  ; XREF OUT: 0xFFF66807:loc_FFF66807
  FFF667FB  6214              add     #1, r4
  FFF667FD  5B44              movu.b  r4, r4
  FFF667FF  6212              add     #1, r2
  FFF66801  6213              add     #1, r3
  FFF66803  61A4              cmp     #0Ah, r4
  FFF66805  29EF              blt.b   loc_FFF667F4  ; XREF OUT: 0xFFF667F4:loc_FFF667F4
loc_FFF66807:
  ; XREF IN: 0xFFF667F9(Code_Near_Jump)
  FFF66807  5B22              movu.b  r2, r2
  FFF66809  FE02F1            mov.b   r1, [r2, r15]
loc_FFF6680C:
  ; XREF IN: 0xFFF667CD(Code_Near_Jump)
  FFF6680C  5B15              movu.b  r1, r5
  FFF6680E  FB62981E0000      mov.l   #byte_1E98, r6  ; XREF OUT: 0x00001E98:byte_1E98
  FFF66814  75153C            mul     #3Ch, r5 ; '<'
  FFF66817  EF01              mov.l   sp, r1
  FFF66819  4B56              add     r5, r6
  FFF6681B  398FFD            bsr.w   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6681E  5801              movu.b  10h+var_10[sp], r1
  FFF66820  5BAA              movu.b  r10, r10
  FFF66822  053641FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF66826  80E9              mov.b   r1, 3[r6]
  FFF66828  B009              movu.b  10h+var_F[sp], r1
  FFF6682A  052E41FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6682E  8161              mov.b   r1, 4[r6]
  FFF66830  B081              movu.b  10h+var_E[sp], r1
  FFF66832  052641FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF66836  8169              mov.b   r1, 5[r6]
  FFF66838  B101              movu.b  10h+var_C[sp], r1
  FFF6683A  051E41FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6683E  81E1              mov.b   r1, 6[r6]
  FFF66840  B109              movu.b  10h+var_B[sp], r1
  FFF66842  051641FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF66846  81E9              mov.b   r1, 7[r6]
  FFF66848  B181              movu.b  10h+var_A[sp], r1
  FFF6684A  050E41FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6684E  8261              mov.b   r1, 8[r6]
  FFF66850  610A              cmp     #0, r10
  FFF66852  3B9D00            bne.w   loc_FFF668EF  ; XREF OUT: 0xFFF668EF:loc_FFF668EF
  FFF66855  716803            add     #3, r6, r8
  FFF66858  FB22FA200000      mov.l   #byte_20FA, r2  ; XREF OUT: 0x000020FA:byte_20FA
  FFF6685E  EF81              mov.l   r8, r1
  FFF66860  6663              mov.l   #6, r3
  FFF66862  05994D01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF66866  6101              cmp     #0, r1
  FFF66868  217B              bne.b   loc_FFF668E3  ; XREF OUT: 0xFFF668E3:loc_FFF668E3
  FFF6686A  716706            add     #6, r6, r7
  FFF6686D  710108            add     #10h+var_8, sp, r1
  FFF66870  EF72              mov.l   r7, r2
  FFF66872  6633              mov.l   #3, r3
  FFF66874  7F8F              smovf
  FFF66876  B285              movu.b  10h+var_6[sp], r5
  FFF66878  6215              add     #1, r5
  FFF6687A  5B54              movu.b  r5, r4
  FFF6687C  8285              mov.b   r5, 10h+var_6[sp]
  FFF6687E  75543C            cmp     #3Ch, r4 ; '<'
  FFF66881  2959              blt.b   loc_FFF668DA  ; XREF OUT: 0xFFF668DA:loc_FFF668DA
  FFF66883  3C0A00            mov.b   #0, 10h+var_6[sp]
  FFF66886  B20D              movu.b  10h+var_7[sp], r5
  FFF66888  6215              add     #1, r5
  FFF6688A  5B54              movu.b  r5, r4
  FFF6688C  820D              mov.b   r5, 10h+var_7[sp]
  FFF6688E  75543C            cmp     #3Ch, r4 ; '<'
  FFF66891  2949              blt.b   loc_FFF668DA  ; XREF OUT: 0xFFF668DA:loc_FFF668DA
  FFF66893  3C0900            mov.b   #0, 10h+var_7[sp]
  FFF66896  B205              movu.b  10h+var_8[sp], r5
  FFF66898  6215              add     #1, r5
  FFF6689A  5B54              movu.b  r5, r4
  FFF6689C  8205              mov.b   r5, 10h+var_8[sp]
  FFF6689E  755418            cmp     #18h, r4
  FFF668A1  2939              blt.b   loc_FFF668DA  ; XREF OUT: 0xFFF668DA:loc_FFF668DA
  FFF668A3  C560050C          mov.b   5[r6], 10h+var_4[sp]
  FFF668A7  C560040D          mov.b   4[r6], 10h+var_3[sp]
  FFF668AB  C560030E          mov.b   3[r6], 10h+var_2[sp]
  FFF668AF  EF71              mov.l   r7, r1
  FFF668B1  6633              mov.l   #3, r3
  FFF668B3  6602              mov.l   #0, r2
  FFF668B5  7F88              sstr.b
  FFF668B7  6040              sub     #4, sp
  FFF668B9  F809A005          mov.w   #5A0h, 14h+var_14[sp]
  FFF668BD  EF74              mov.l   r7, r4
  FFF668BF  710310            add     #14h+var_4, sp, r3
  FFF668C2  EF72              mov.l   r7, r2
  FFF668C4  710110            add     #14h+var_4, sp, r1
  FFF668C7  055162FF          bsr.a   sub_FFF5CB18  ; XREF OUT: 0xFFF5CB18:sub_FFF5CB18
  FFF668CB  6240              add     #4, sp
  FFF668CD  C5060C05          mov.b   10h+var_4[sp], 5[r6]
  FFF668D1  C5060D04          mov.b   10h+var_3[sp], 4[r6]
  FFF668D5  C5060E03          mov.b   10h+var_2[sp], 3[r6]
  FFF668D9  0A                bra.s   loc_FFF668E3  ; XREF OUT: 0xFFF668E3:loc_FFF668E3
loc_FFF668DA:
  ; XREF IN: 0xFFF66881(Code_Near_Jump), 0xFFF66891(Code_Near_Jump), 0xFFF668A1(Code_Near_Jump)
  FFF668DA  EF71              mov.l   r7, r1
  FFF668DC  710208            add     #10h+var_8, sp, r2
  FFF668DF  6633              mov.l   #3, r3
  FFF668E1  7F8F              smovf
loc_FFF668E3:
  ; XREF IN: 0xFFF66868(Code_Near_Jump), 0xFFF668D9(Code_Near_Jump)
  FFF668E3  FB12FA200000      mov.l   #byte_20FA, r1  ; XREF OUT: 0x000020FA:byte_20FA
  FFF668E9  EF82              mov.l   r8, r2
  FFF668EB  6663              mov.l   #6, r3
  FFF668ED  7F8F              smovf
loc_FFF668EF:
  ; XREF IN: 0xFFF66852(Code_Near_Jump)
  FFF668EF  C369              mov.b   r9, [r6]
  FFF668F1  C76A01            mov.b   r10, 1[r6]
  FFF668F4  3C6201            mov.b   #1, 2[r6]
  FFF668F7  610A              cmp     #0, r10
  FFF668F9  1F                bne.s   loc_FFF66900  ; XREF OUT: 0xFFF66900:loc_FFF66900
  FFF668FA  71610C            add     #0Ch, r6, r1
  FFF668FD  3929F4            bsr.w   sub_FFF65D26  ; XREF OUT: 0xFFF65D26:sub_FFF65D26
loc_FFF66900:
  ; XREF IN: 0xFFF668F9(Code_Near_Jump)
  FFF66900  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF66906  3CD500            mov.b   #0, 15h[r5]
  FFF66909  3F6A09            rtsd    #24h, r6-r10
