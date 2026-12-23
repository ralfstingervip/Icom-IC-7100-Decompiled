; ============================================================================
; Function: sub_FFF2FB0D
; Address:  0xFFF2FB0D - 0xFFF2FCD7 (size=458 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF115FF (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF30657 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30873 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF30DAF (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31298 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF314C6 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF4C8EA (sub_FFF4C857) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4A8A1 (sub_FFF4A8A1) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF1B592 (sub_FFF1B592) [Code_Near_Call]
; ============================================================================

sub_FFF2FB0D:
  ; XREF IN: 0xFFF115FF(Code_Near_Call), 0xFFF30657(Code_Near_Call), 0xFFF30873(Code_Near_Call), 0xFFF30DAF(Code_Near_Call), 0xFFF31298(Code_Near_Call), 0xFFF314C6(Code_Near_Call), 0xFFF4C8EA(Code_Near_Call)
  FFF2FB0D  6E6D              pushm   r6-r13
  FFF2FB0F  60C0              sub     #0Ch, sp
  FFF2FB11  5B47              movu.b  r4, r7
  FFF2FB13  EF26              mov.l   r2, r6
  FFF2FB15  EF39              mov.l   r3, r9
  FFF2FB17  660A              mov.l   #0, r10
  FFF2FB19  FD745701          min     #1, r7
  FFF2FB1D  6673              mov.l   #7, r3
  FFF2FB1F  754220            mov.l   #20h, r2 ; ' '
  FFF2FB22  EF1C              mov.l   r1, r12
  FFF2FB24  590D30            movu.b  0Ch+arg_0[sp], r13
  FFF2FB27  590B31            movu.b  0Ch+arg_1[sp], r11
  FFF2FB2A  EFA8              mov.l   r10, r8
  FFF2FB2C  5B77              movu.b  r7, r7
  FFF2FB2E  7F88              sstr.b
  FFF2FB30  5B99              movu.b  r9, r9
  FFF2FB32  6109              cmp     #0, r9
  FFF2FB34  3A8001            beq.w   loc_FFF2FCB4  ; XREF OUT: 0xFFF2FCB4:loc_FFF2FCB4
  FFF2FB37  7506FF            cmp     #-1, r6
  FFF2FB3A  3A9801            beq.w   loc_FFF2FCD2  ; XREF OUT: 0xFFF2FCD2:loc_FFF2FCD2
  FFF2FB3D  610B              cmp     #0, r11
  FFF2FB3F  3A8A00            beq.w   loc_FFF2FBC9  ; XREF OUT: 0xFFF2FBC9:loc_FFF2FBC9
  FFF2FB42  EF61              mov.l   r6, r1
  FFF2FB44  055DAD01          bsr.a   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF2FB48  6107              cmp     #0, r7
  FFF2FB4A  1F                bne.s   loc_FFF2FB51  ; XREF OUT: 0xFFF2FB51:loc_FFF2FB51
  FFF2FB4B  76060B27          cmp     #270Bh, r6
  FFF2FB4F  230E              bltu.b  loc_FFF2FB5D  ; XREF OUT: 0xFFF2FB5D:loc_FFF2FB5D
loc_FFF2FB51:
  ; XREF IN: 0xFFF2FB4A(Code_Near_Jump)
  FFF2FB51  6117              cmp     #1, r7
  FFF2FB53  2176              bne.b   loc_FFF2FBC9  ; XREF OUT: 0xFFF2FBC9:loc_FFF2FBC9
  FFF2FB55  76019B14          cmp     #149Bh, r1
  FFF2FB59  2270              bgeu.b  loc_FFF2FBC9  ; XREF OUT: 0xFFF2FBC9:loc_FFF2FBC9
  FFF2FB5B  EF16              mov.l   r1, r6
loc_FFF2FB5D:
  ; XREF IN: 0xFFF2FB4F(Code_Near_Jump)
  FFF2FB5D  716205            add     #5, r6, r2
  FFF2FB60  FD74920A          divu    #0Ah, r2
  FFF2FB64  EF01              mov.l   sp, r1
  FFF2FB66  6633              mov.l   #3, r3
  FFF2FB68  05A2AEFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2FB6C  EF02              mov.l   sp, r2
  FFF2FB6E  710104            add     #0Ch+var_8, sp, r1
  FFF2FB71  6633              mov.l   #3, r3
  FFF2FB73  055FB1FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2FB77  2E0E              bra.b   loc_FFF2FB85  ; XREF OUT: 0xFFF2FB85:loc_FFF2FB85
loc_FFF2FB79:
  ; XREF IN: 0xFFF2FB89(Code_Near_Jump)
  FFF2FB79  710304            add     #0Ch+var_8, sp, r3
  FFF2FB7C  FECA35            movu.b  [r10, r3], r5
  FFF2FB7F  755530            cmp     #30h, r5 ; '0'
  FFF2FB82  19                bne.s   loc_FFF2FB8B  ; XREF OUT: 0xFFF2FB8B:loc_FFF2FB8B
  FFF2FB83  621A              add     #1, r10
loc_FFF2FB85:
  ; XREF IN: 0xFFF2FB77(Code_Near_Jump)
  FFF2FB85  5BAA              movu.b  r10, r10
  FFF2FB87  615A              cmp     #5, r10
  FFF2FB89  23F0              bltu.b  loc_FFF2FB79  ; XREF OUT: 0xFFF2FB79:loc_FFF2FB79
loc_FFF2FB8B:
  ; XREF IN: 0xFFF2FB82(Code_Near_Jump), 0xFFF2FBA2(Code_Near_Jump)
  FFF2FB8B  5B88              movu.b  r8, r8
  FFF2FB8D  FF26C8            add     r12, r8, r6
  FFF2FB90  616A              cmp     #6, r10
  FFF2FB92  2212              bgeu.b  loc_FFF2FBA4  ; XREF OUT: 0xFFF2FBA4:loc_FFF2FBA4
  FFF2FB94  710404            add     #0Ch+var_8, sp, r4
  FFF2FB97  FECA45            movu.b  [r10, r4], r5
  FFF2FB9A  621A              add     #1, r10
  FFF2FB9C  C365              mov.b   r5, [r6]
  FFF2FB9E  5BAA              movu.b  r10, r10
  FFF2FBA0  6218              add     #1, r8
  FFF2FBA2  2EE9              bra.b   loc_FFF2FB8B  ; XREF OUT: 0xFFF2FB8B:loc_FFF2FB8B
loc_FFF2FBA4:
  ; XREF IN: 0xFFF2FB92(Code_Near_Jump)
  FFF2FBA4  66F4              mov.l   #0Fh, r4
  FFF2FBA6  754330            mov.l   #30h, r3 ; '0'
  FFF2FBA9  EFC1              mov.l   r12, r1
  FFF2FBAB  EF82              mov.l   r8, r2
  FFF2FBAD  05A684FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FBB1  FB422DEAF9FF      mov.l   #aFt_0, r4; "ft"  ; XREF OUT: 0xFFF9EA2D:aFt_0
  FFF2FBB7  6107              cmp     #0, r7
  FFF2FBB9  3BF500            bne.w   loc_FFF2FCAE  ; XREF OUT: 0xFFF2FCAE:loc_FFF2FCAE
  FFF2FBBC  FB422BEAF9FF      mov.l   #aM_2, r4; "m"  ; XREF OUT: 0xFFF9EA2B:aM_2
  FFF2FBC2  C046              mov.b   [r4], [r6]
  FFF2FBC4  6218              add     #1, r8
  FFF2FBC6  380C01            bra.w   loc_FFF2FCD2  ; XREF OUT: 0xFFF2FCD2:loc_FFF2FCD2
loc_FFF2FBC9:
  ; XREF IN: 0xFFF2FB3F(Code_Near_Jump), 0xFFF2FB53(Code_Near_Jump), 0xFFF2FB59(Code_Near_Jump)
  FFF2FBC9  FD749664          divu    #64h, r6 ; 'd'
  FFF2FBCD  6117              cmp     #1, r7
  FFF2FBCF  2111              bne.b   loc_FFF2FBE0  ; XREF OUT: 0xFFF2FBE0:loc_FFF2FBE0
  FFF2FBD1  6624              mov.l   #2, r4
  FFF2FBD3  6603              mov.l   #0, r3
  FFF2FBD5  FB26FF            mov.l   #-1, r2
  FFF2FBD8  EF61              mov.l   r6, r1
  FFF2FBDA  05B8B9FE          bsr.a   sub_FFF1B592  ; XREF OUT: 0xFFF1B592:sub_FFF1B592
  FFF2FBDE  EF16              mov.l   r1, r6
loc_FFF2FBE0:
  ; XREF IN: 0xFFF2FBCF(Code_Near_Jump)
  FFF2FBE0  611D              cmp     #1, r13
  FFF2FBE2  1F                bne.s   loc_FFF2FBE9  ; XREF OUT: 0xFFF2FBE9:loc_FFF2FBE9
  FFF2FBE3  76060B27          cmp     #270Bh, r6
  FFF2FBE7  230C              bltu.b  loc_FFF2FBF3  ; XREF OUT: 0xFFF2FBF3:loc_FFF2FBF3
loc_FFF2FBE9:
  ; XREF IN: 0xFFF2FBE2(Code_Near_Jump)
  FFF2FBE9  612D              cmp     #2, r13
  FFF2FBEB  214A              bne.b   loc_FFF2FC35  ; XREF OUT: 0xFFF2FC35:loc_FFF2FC35
  FFF2FBED  7606E303          cmp     #3E3h, r6
  FFF2FBF1  2244              bgeu.b  loc_FFF2FC35  ; XREF OUT: 0xFFF2FC35:loc_FFF2FC35
loc_FFF2FBF3:
  ; XREF IN: 0xFFF2FBE7(Code_Near_Jump)
  FFF2FBF3  716205            add     #5, r6, r2
  FFF2FBF6  FD74920A          divu    #0Ah, r2
  FFF2FBFA  EF01              mov.l   sp, r1
  FFF2FBFC  6633              mov.l   #3, r3
  FFF2FBFE  050CAEFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2FC02  EF02              mov.l   sp, r2
  FFF2FC04  710104            add     #0Ch+var_8, sp, r1
  FFF2FC07  6633              mov.l   #3, r3
  FFF2FC09  05C9B0FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2FC0D  B18D              movu.b  0Ch+var_5[sp], r5
  FFF2FC0F  C3C5              mov.b   r5, [r12]
  FFF2FC11  755530            cmp     #30h, r5 ; '0'
  FFF2FC14  13                beq.s   loc_FFF2FC17  ; XREF OUT: 0xFFF2FC17:loc_FFF2FC17
  FFF2FC15  6618              mov.l   #1, r8
loc_FFF2FC17:
  ; XREF IN: 0xFFF2FC14(Code_Near_Jump)
  FFF2FC17  B205              movu.b  0Ch+var_4[sp], r5
  FFF2FC19  FE08C5            mov.b   r5, [r8, r12]
  FFF2FC1C  6218              add     #1, r8
  FFF2FC1E  75452E            mov.l   #2Eh, r5 ; '.'
  FFF2FC21  5B88              movu.b  r8, r8
  FFF2FC23  FE08C5            mov.b   r5, [r8, r12]
  FFF2FC26  6218              add     #1, r8
  FFF2FC28  B20D              movu.b  0Ch+var_3[sp], r5
  FFF2FC2A  5B88              movu.b  r8, r8
  FFF2FC2C  FE08C5            mov.b   r5, [r8, r12]
  FFF2FC2F  6218              add     #1, r8
  FFF2FC31  5B88              movu.b  r8, r8
  FFF2FC33  2E5C              bra.b   loc_FFF2FC8F  ; XREF OUT: 0xFFF2FC8F:loc_FFF2FC8F
loc_FFF2FC35:
  ; XREF IN: 0xFFF2FBEB(Code_Near_Jump), 0xFFF2FBF1(Code_Near_Jump)
  FFF2FC35  74064E969800      cmp     #98964Eh, r6
  FFF2FC3B  2249              bgeu.b  loc_FFF2FC84  ; XREF OUT: 0xFFF2FC84:loc_FFF2FC84
  FFF2FC3D  716232            add     #32h, r6, r2 ; '2'
  FFF2FC40  FD749264          divu    #64h, r2 ; 'd'
  FFF2FC44  EF01              mov.l   sp, r1
  FFF2FC46  6633              mov.l   #3, r3
  FFF2FC48  05C2ADFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2FC4C  EF02              mov.l   sp, r2
  FFF2FC4E  710104            add     #0Ch+var_8, sp, r1
  FFF2FC51  6633              mov.l   #3, r3
  FFF2FC53  057FB0FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2FC57  2E0E              bra.b   loc_FFF2FC65  ; XREF OUT: 0xFFF2FC65:loc_FFF2FC65
loc_FFF2FC59:
  ; XREF IN: 0xFFF2FC69(Code_Near_Jump)
  FFF2FC59  710304            add     #0Ch+var_8, sp, r3
  FFF2FC5C  FECA35            movu.b  [r10, r3], r5
  FFF2FC5F  755530            cmp     #30h, r5 ; '0'
  FFF2FC62  19                bne.s   loc_FFF2FC6B  ; XREF OUT: 0xFFF2FC6B:loc_FFF2FC6B
  FFF2FC63  621A              add     #1, r10
loc_FFF2FC65:
  ; XREF IN: 0xFFF2FC57(Code_Near_Jump)
  FFF2FC65  5BAA              movu.b  r10, r10
  FFF2FC67  615A              cmp     #5, r10
  FFF2FC69  23F0              bltu.b  loc_FFF2FC59  ; XREF OUT: 0xFFF2FC59:loc_FFF2FC59
loc_FFF2FC6B:
  ; XREF IN: 0xFFF2FC62(Code_Near_Jump), 0xFFF2FC82(Code_Near_Jump)
  FFF2FC6B  5B88              movu.b  r8, r8
  FFF2FC6D  FF26C8            add     r12, r8, r6
  FFF2FC70  616A              cmp     #6, r10
  FFF2FC72  2220              bgeu.b  loc_FFF2FC92  ; XREF OUT: 0xFFF2FC92:loc_FFF2FC92
  FFF2FC74  710404            add     #0Ch+var_8, sp, r4
  FFF2FC77  FECA45            movu.b  [r10, r4], r5
  FFF2FC7A  621A              add     #1, r10
  FFF2FC7C  C365              mov.b   r5, [r6]
  FFF2FC7E  5BAA              movu.b  r10, r10
  FFF2FC80  6218              add     #1, r8
  FFF2FC82  2EE9              bra.b   loc_FFF2FC6B  ; XREF OUT: 0xFFF2FC6B:loc_FFF2FC6B
loc_FFF2FC84:
  ; XREF IN: 0xFFF2FC3B(Code_Near_Jump)
  FFF2FC84  EFC1              mov.l   r12, r1
  FFF2FC86  6653              mov.l   #5, r3
  FFF2FC88  75422A            mov.l   #2Ah, r2 ; '*'
  FFF2FC8B  7F88              sstr.b
  FFF2FC8D  6658              mov.l   #5, r8
loc_FFF2FC8F:
  ; XREF IN: 0xFFF2FC33(Code_Near_Jump)
  FFF2FC8F  FF26C8            add     r12, r8, r6
loc_FFF2FC92:
  ; XREF IN: 0xFFF2FC72(Code_Near_Jump)
  FFF2FC92  66F4              mov.l   #0Fh, r4
  FFF2FC94  754330            mov.l   #30h, r3 ; '0'
  FFF2FC97  EFC1              mov.l   r12, r1
  FFF2FC99  EF82              mov.l   r8, r2
  FFF2FC9B  05B883FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FC9F  FB4233EAF9FF      mov.l   #aMl, r4; "ml"  ; XREF OUT: 0xFFF9EA33:aMl
  FFF2FCA5  6107              cmp     #0, r7
  FFF2FCA7  1F                bne.s   loc_FFF2FCAE  ; XREF OUT: 0xFFF2FCAE:loc_FFF2FCAE
  FFF2FCA8  FB4230EAF9FF      mov.l   #aKm, r4; "km"  ; XREF OUT: 0xFFF9EA30:aKm
loc_FFF2FCAE:
  ; XREF IN: 0xFFF2FBB9(Code_Near_Jump), 0xFFF2FCA7(Code_Near_Jump)
  FFF2FCAE  D046              mov.w   [r4], [r6]
  FFF2FCB0  6228              add     #2, r8
  FFF2FCB2  2E20              bra.b   loc_FFF2FCD2  ; XREF OUT: 0xFFF2FCD2:loc_FFF2FCD2
loc_FFF2FCB4:
  ; XREF IN: 0xFFF2FB34(Code_Near_Jump)
  FFF2FCB4  EFC1              mov.l   r12, r1
  FFF2FCB6  6653              mov.l   #5, r3
  FFF2FCB8  754214            mov.l   #14h, r2
  FFF2FCBB  7F88              sstr.b
  FFF2FCBD  625C              add     #5, r12
  FFF2FCBF  FB3233EAF9FF      mov.l   #aMl, r3; "ml"  ; XREF OUT: 0xFFF9EA33:aMl
  FFF2FCC5  6107              cmp     #0, r7
  FFF2FCC7  1F                bne.s   loc_FFF2FCCE  ; XREF OUT: 0xFFF2FCCE:loc_FFF2FCCE
  FFF2FCC8  FB3230EAF9FF      mov.l   #aKm, r3; "km"  ; XREF OUT: 0xFFF9EA30:aKm
loc_FFF2FCCE:
  ; XREF IN: 0xFFF2FCC7(Code_Near_Jump)
  FFF2FCCE  D03C              mov.w   [r3], [r12]
  FFF2FCD0  6678              mov.l   #7, r8
loc_FFF2FCD2:
  ; XREF IN: 0xFFF2FB3A(Code_Near_Jump), 0xFFF2FBC6(Code_Near_Jump), 0xFFF2FCB2(Code_Near_Jump)
  FFF2FCD2  5B81              movu.b  r8, r1
  FFF2FCD4  3F6D0B            rtsd    #2Ch, r6-r13
