; ============================================================================
; Function: sub_FFF56AAE
; Address:  0xFFF56AAE - 0xFFF56BA0 (size=242 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF565D8 (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF56604 (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF56617 (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF567BA (sub_FFF5677A) [Code_Near_Call]
;   <- 0xFFF56DF6 (sub_FFF56DD3) [Code_Near_Call]
;   <- 0xFFF56E1C (sub_FFF56E14) [Code_Near_Call]
;   <- 0xFFF56E41 (sub_FFF56E38) [Code_Near_Call]
;   <- 0xFFF56E6D (sub_FFF56E5D) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF56EFB (sub_FFF56EFB) [Code_Near_Call]
;   -> 0xFFF56AA6 (sub_FFF56AA6) [Code_Near_Call]
;   -> 0xFFF56A9E (sub_FFF56A9E) [Code_Near_Call]
;   -> 0xFFF56ED0 (sub_FFF56ED0) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF56F61 (sub_FFF56F61) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EF3C: '        '
;   0xFFF9EF45: 'CQCQCQ  '
; ============================================================================

sub_FFF56AAE:
  ; XREF IN: 0xFFF565D8(Code_Near_Call), 0xFFF56604(Code_Near_Call), 0xFFF56617(Code_Near_Call), 0xFFF567BA(Code_Near_Call), 0xFFF56DF6(Code_Near_Call), 0xFFF56E1C(Code_Near_Call), 0xFFF56E41(Code_Near_Call), 0xFFF56E6D(Code_Near_Call)
  FFF56AAE  6E67              pushm   r6-r7
  FFF56AB0  7100F0            add     #-10h, sp, sp
  FFF56AB3  6607              mov.l   #0, r7
  FFF56AB5  EF16              mov.l   r1, r6
  FFF56AB7  EF01              mov.l   sp, r1
  FFF56AB9  6683              mov.l   #8, r3
  FFF56ABB  EF72              mov.l   r7, r2
  FFF56ABD  7F88              sstr.b
  FFF56ABF  5B66              movu.b  r6, r6
  FFF56AC1  6116              cmp     #1, r6
  FFF56AC3  17                beq.s   loc_FFF56ACA  ; XREF OUT: 0xFFF56ACA:loc_FFF56ACA
  FFF56AC4  6136              cmp     #3, r6
  FFF56AC6  201E              beq.b   loc_FFF56AE4  ; XREF OUT: 0xFFF56AE4:loc_FFF56AE4
  FFF56AC8  2E6F              bra.b   loc_FFF56B37  ; XREF OUT: 0xFFF56B37:loc_FFF56B37
loc_FFF56ACA:
  ; XREF IN: 0xFFF56AC3(Code_Near_Jump)
  FFF56ACA  EF01              mov.l   sp, r1
  FFF56ACC  6602              mov.l   #0, r2
  FFF56ACE  392D04            bsr.w   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF56AD1  6601              mov.l   #0, r1
  FFF56AD3  39D3FF            bsr.w   sub_FFF56AA6  ; XREF OUT: 0xFFF56AA6:sub_FFF56AA6
  FFF56AD6  6617              mov.l   #1, r7
  FFF56AD8  6101              cmp     #0, r1
  FFF56ADA  3BA700            bne.w   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56ADD  710108            add     #10h+var_8, sp, r1
  FFF56AE0  6612              mov.l   #1, r2
  FFF56AE2  2E2D              bra.b   loc_FFF56B0F  ; XREF OUT: 0xFFF56B0F:loc_FFF56B0F
loc_FFF56AE4:
  ; XREF IN: 0xFFF56AC6(Code_Near_Jump)
  FFF56AE4  6617              mov.l   #1, r7
  FFF56AE6  EF01              mov.l   sp, r1
  FFF56AE8  EF72              mov.l   r7, r2
  FFF56AEA  391104            bsr.w   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF56AED  EF71              mov.l   r7, r1
  FFF56AEF  39B7FF            bsr.w   sub_FFF56AA6  ; XREF OUT: 0xFFF56AA6:sub_FFF56AA6
  FFF56AF2  6101              cmp     #0, r1
  FFF56AF4  3B8D00            bne.w   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56AF7  6601              mov.l   #0, r1
  FFF56AF9  39ADFF            bsr.w   sub_FFF56AA6  ; XREF OUT: 0xFFF56AA6:sub_FFF56AA6
  FFF56AFC  6101              cmp     #0, r1
  FFF56AFE  3A8300            beq.w   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56B01  6601              mov.l   #0, r1
  FFF56B03  399BFF            bsr.w   sub_FFF56A9E  ; XREF OUT: 0xFFF56A9E:sub_FFF56A9E
  FFF56B06  6101              cmp     #0, r1
  FFF56B08  2079              beq.b   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56B0A  710108            add     #10h+var_8, sp, r1
  FFF56B0D  6622              mov.l   #2, r2
loc_FFF56B0F:
  ; XREF IN: 0xFFF56AE2(Code_Near_Jump)
  FFF56B0F  39C103            bsr.w   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
  FFF56B12  710208            add     #10h+var_8, sp, r2
  FFF56B15  EF01              mov.l   sp, r1
  FFF56B17  6683              mov.l   #8, r3
  FFF56B19  05E24A02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56B1D  6101              cmp     #0, r1
  FFF56B1F  2062              beq.b   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56B21  FB2222EA0000      mov.l   #byte_EA22, r2  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF56B27  EF01              mov.l   sp, r1
  FFF56B29  6673              mov.l   #7, r3
  FFF56B2B  05D04A02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56B2F  6101              cmp     #0, r1
  FFF56B31  2050              beq.b   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56B33  6607              mov.l   #0, r7
  FFF56B35  2E4C              bra.b   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
loc_FFF56B37:
  ; XREF IN: 0xFFF56AC8(Code_Near_Jump)
  FFF56B37  FBF2C4420000      mov.l   #byte_42C4, r15  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56B3D  45F66E            cmp     6Eh[r15], r6
  FFF56B40  2A41              bgt.b   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56B42  6106              cmp     #0, r6
  FFF56B44  11                beq.s   loc_FFF56B4D  ; XREF OUT: 0xFFF56B4D:loc_FFF56B4D
  FFF56B45  6126              cmp     #2, r6
  FFF56B47  1C                bne.s   loc_FFF56B4B  ; XREF OUT: 0xFFF56B4B:loc_FFF56B4B
  FFF56B48  6016              sub     #1, r6
  FFF56B4A  0B                bra.s   loc_FFF56B4D  ; XREF OUT: 0xFFF56B4D:loc_FFF56B4D
loc_FFF56B4B:
  ; XREF IN: 0xFFF56B47(Code_Near_Jump)
  FFF56B4B  6026              sub     #2, r6
loc_FFF56B4D:
  ; XREF IN: 0xFFF56B44(Code_Near_Jump), 0xFFF56B4A(Code_Near_Jump)
  FFF56B4D  5B61              movu.b  r6, r1
  FFF56B4F  391204            bsr.w   sub_FFF56F61  ; XREF OUT: 0xFFF56F61:sub_FFF56F61
  FFF56B52  6101              cmp     #0, r1
  FFF56B54  212B              bne.b   loc_FFF56B7F  ; XREF OUT: 0xFFF56B7F:loc_FFF56B7F
  FFF56B56  EF01              mov.l   sp, r1
  FFF56B58  5B62              movu.b  r6, r2
  FFF56B5A  397603            bsr.w   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
  FFF56B5D  FB223CEFF9FF      mov.l   #asc_FFF9EF3C, r2; "        "  ; XREF OUT: 0xFFF9EF3C:asc_FFF9EF3C
  FFF56B63  EF01              mov.l   sp, r1
  FFF56B65  6683              mov.l   #8, r3
  FFF56B67  05944A02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56B6B  6101              cmp     #0, r1
  FFF56B6D  2114              bne.b   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
  FFF56B6F  FBF2C4420000      mov.l   #byte_42C4, r15  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56B75  58F5              movu.b  [r15], r5
  FFF56B77  6105              cmp     #0, r5
  FFF56B79  1E                bne.s   loc_FFF56B7F  ; XREF OUT: 0xFFF56B7F:loc_FFF56B7F
  FFF56B7A  5B66              movu.b  r6, r6
  FFF56B7C  6106              cmp     #0, r6
  FFF56B7E  13                beq.s   loc_FFF56B81  ; XREF OUT: 0xFFF56B81:loc_FFF56B81
loc_FFF56B7F:
  ; XREF IN: 0xFFF56B54(Code_Near_Jump), 0xFFF56B79(Code_Near_Jump)
  FFF56B7F  6617              mov.l   #1, r7
loc_FFF56B81:
  ; XREF IN: 0xFFF56ADA(Code_Near_Jump), 0xFFF56AF4(Code_Near_Jump), 0xFFF56AFE(Code_Near_Jump), 0xFFF56B08(Code_Near_Jump), 0xFFF56B1F(Code_Near_Jump), 0xFFF56B31(Code_Near_Jump), 0xFFF56B35(Code_Near_Jump), 0xFFF56B40(Code_Near_Jump), ... (+2)
  FFF56B81  5805              movu.b  10h+var_10[sp], r5
  FFF56B83  75552F            cmp     #2Fh, r5 ; '/'
  FFF56B86  2013              beq.b   loc_FFF56B99  ; XREF OUT: 0xFFF56B99:loc_FFF56B99
  FFF56B88  FB2245EFF9FF      mov.l   #aCqcqcq_1, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9EF45:aCqcqcq_1
  FFF56B8E  EF01              mov.l   sp, r1
  FFF56B90  6683              mov.l   #8, r3
  FFF56B92  05694A02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56B96  6101              cmp     #0, r1
  FFF56B98  1B                bne.s   loc_FFF56B9B  ; XREF OUT: 0xFFF56B9B:loc_FFF56B9B
loc_FFF56B99:
  ; XREF IN: 0xFFF56B86(Code_Near_Jump)
  FFF56B99  6617              mov.l   #1, r7
loc_FFF56B9B:
  ; XREF IN: 0xFFF56B98(Code_Near_Jump)
  FFF56B9B  EF71              mov.l   r7, r1
  FFF56B9D  3F6706            rtsd    #18h, r6-r7
