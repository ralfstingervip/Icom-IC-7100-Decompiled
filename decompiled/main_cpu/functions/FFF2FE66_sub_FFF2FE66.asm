; ============================================================================
; Function: sub_FFF2FE66
; Address:  0xFFF2FE66 - 0xFFF2FF4D (size=231 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF115DC (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF30685 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30B6D (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30D9D (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31686 (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF31ACC (sub_FFF31A79) [Code_Near_Call]
;   <- 0xFFF335AB (sub_FFF33411) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF2FE66:
  ; XREF IN: 0xFFF115DC(Code_Near_Call), 0xFFF30685(Code_Near_Call), 0xFFF30B6D(Code_Near_Call), 0xFFF30D9D(Code_Near_Call), 0xFFF31686(Code_Near_Call), 0xFFF31ACC(Code_Near_Call), 0xFFF335AB(Code_Near_Call)
  FFF2FE66  6E6C              pushm   r6-r12
  FFF2FE68  60C0              sub     #0Ch, sp
  FFF2FE6A  EF26              mov.l   r2, r6
  FFF2FE6C  EF38              mov.l   r3, r8
  FFF2FE6E  6609              mov.l   #0, r9
  FFF2FE70  6683              mov.l   #8, r3
  FFF2FE72  754220            mov.l   #20h, r2 ; ' '
  FFF2FE75  EF1B              mov.l   r1, r11
  FFF2FE77  EF4C              mov.l   r4, r12
  FFF2FE79  EF9A              mov.l   r9, r10
  FFF2FE7B  EF97              mov.l   r9, r7
  FFF2FE7D  7F88              sstr.b
  FFF2FE7F  5B88              movu.b  r8, r8
  FFF2FE81  FD745801          min     #1, r8
  FFF2FE85  5B88              movu.b  r8, r8
  FFF2FE87  7406FFFFFF7F      cmp     #7FFFFFFFh, r6
  FFF2FE8D  3A8A00            beq.w   loc_FFF2FF17  ; XREF OUT: 0xFFF2FF17:loc_FFF2FF17
  FFF2FE90  6106              cmp     #0, r6
  FFF2FE92  280D              bge.b   loc_FFF2FE9F  ; XREF OUT: 0xFFF2FE9F:loc_FFF2FE9F
  FFF2FE94  6617              mov.l   #1, r7
  FFF2FE96  EF7A              mov.l   r7, r10
  FFF2FE98  EF79              mov.l   r7, r9
  FFF2FE9A  7E16              neg     r6
  FFF2FE9C  F8B414            mov.b   #14h, [r11]
loc_FFF2FE9F:
  ; XREF IN: 0xFFF2FE92(Code_Near_Jump)
  FFF2FE9F  6108              cmp     #0, r8
  FFF2FEA1  19                bne.s   loc_FFF2FEAA  ; XREF OUT: 0xFFF2FEAA:loc_FFF2FEAA
  FFF2FEA2  EF61              mov.l   r6, r1
  FFF2FEA4  0557AA01          bsr.a   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF2FEA8  EF16              mov.l   r1, r6
loc_FFF2FEAA:
  ; XREF IN: 0xFFF2FEA1(Code_Near_Jump)
  FFF2FEAA  6256              add     #5, r6
  FFF2FEAC  FD74960A          divu    #0Ah, r6
  FFF2FEB0  EF01              mov.l   sp, r1
  FFF2FEB2  6633              mov.l   #3, r3
  FFF2FEB4  EF62              mov.l   r6, r2
  FFF2FEB6  0554ABFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2FEBA  EF02              mov.l   sp, r2
  FFF2FEBC  710104            add     #0Ch+var_8, sp, r1
  FFF2FEBF  6633              mov.l   #3, r3
  FFF2FEC1  0511AEFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2FEC5  6107              cmp     #0, r7
  FFF2FEC7  18                bne.s   loc_FFF2FECF  ; XREF OUT: 0xFFF2FECF:loc_FFF2FECF
  FFF2FEC8  77063F420F        cmp     #0F423Fh, r6
  FFF2FECD  250D              bleu.b  loc_FFF2FEDA  ; XREF OUT: 0xFFF2FEDA:loc_FFF2FEDA
loc_FFF2FECF:
  ; XREF IN: 0xFFF2FEC7(Code_Near_Jump)
  FFF2FECF  6107              cmp     #0, r7
  FFF2FED1  203C              beq.b   loc_FFF2FF0D  ; XREF OUT: 0xFFF2FF0D:loc_FFF2FF0D
  FFF2FED3  77069F8601        cmp     #1869Fh, r6
  FFF2FED8  2435              bgtu.b  loc_FFF2FF0D  ; XREF OUT: 0xFFF2FF0D:loc_FFF2FF0D
loc_FFF2FEDA:
  ; XREF IN: 0xFFF2FECD(Code_Near_Jump)
  FFF2FEDA  5BCC              movu.b  r12, r12
  FFF2FEDC  610C              cmp     #0, r12
  FFF2FEDE  2110              bne.b   loc_FFF2FEEE  ; XREF OUT: 0xFFF2FEEE:loc_FFF2FEEE
  FFF2FEE0  2E14              bra.b   loc_FFF2FEF4  ; XREF OUT: 0xFFF2FEF4:loc_FFF2FEF4
loc_FFF2FEE2:
  ; XREF IN: 0xFFF2FEF2(Code_Near_Jump)
  FFF2FEE2  710304            add     #0Ch+var_8, sp, r3
  FFF2FEE5  FEC935            movu.b  [r9, r3], r5
  FFF2FEE8  755530            cmp     #30h, r5 ; '0'
  FFF2FEEB  19                bne.s   loc_FFF2FEF4  ; XREF OUT: 0xFFF2FEF4:loc_FFF2FEF4
  FFF2FEEC  6219              add     #1, r9
loc_FFF2FEEE:
  ; XREF IN: 0xFFF2FEDE(Code_Near_Jump)
  FFF2FEEE  5B99              movu.b  r9, r9
  FFF2FEF0  6159              cmp     #5, r9
  FFF2FEF2  23F0              bltu.b  loc_FFF2FEE2  ; XREF OUT: 0xFFF2FEE2:loc_FFF2FEE2
loc_FFF2FEF4:
  ; XREF IN: 0xFFF2FEE0(Code_Near_Jump), 0xFFF2FEEB(Code_Near_Jump), 0xFFF2FF0B(Code_Near_Jump)
  FFF2FEF4  5BAA              movu.b  r10, r10
  FFF2FEF6  FF23BA            add     r11, r10, r3
  FFF2FEF9  6169              cmp     #6, r9
  FFF2FEFB  222A              bgeu.b  loc_FFF2FF25  ; XREF OUT: 0xFFF2FF25:loc_FFF2FF25
  FFF2FEFD  710404            add     #0Ch+var_8, sp, r4
  FFF2FF00  FEC945            movu.b  [r9, r4], r5
  FFF2FF03  6219              add     #1, r9
  FFF2FF05  C335              mov.b   r5, [r3]
  FFF2FF07  5B99              movu.b  r9, r9
  FFF2FF09  621A              add     #1, r10
  FFF2FF0B  2EE9              bra.b   loc_FFF2FEF4  ; XREF OUT: 0xFFF2FEF4:loc_FFF2FEF4
loc_FFF2FF0D:
  ; XREF IN: 0xFFF2FED1(Code_Near_Jump), 0xFFF2FED8(Code_Near_Jump)
  FFF2FF0D  EFB1              mov.l   r11, r1
  FFF2FF0F  6663              mov.l   #6, r3
  FFF2FF11  75422A            mov.l   #2Ah, r2 ; '*'
  FFF2FF14  7F88              sstr.b
  FFF2FF16  0A                bra.s   loc_FFF2FF20  ; XREF OUT: 0xFFF2FF20:loc_FFF2FF20
loc_FFF2FF17:
  ; XREF IN: 0xFFF2FE8D(Code_Near_Jump)
  FFF2FF17  EFB1              mov.l   r11, r1
  FFF2FF19  6663              mov.l   #6, r3
  FFF2FF1B  754214            mov.l   #14h, r2
  FFF2FF1E  7F88              sstr.b
loc_FFF2FF20:
  ; XREF IN: 0xFFF2FF16(Code_Near_Jump)
  FFF2FF20  666A              mov.l   #6, r10
  FFF2FF22  FF23BA            add     r11, r10, r3
loc_FFF2FF25:
  ; XREF IN: 0xFFF2FEFB(Code_Near_Jump)
  FFF2FF25  6108              cmp     #0, r8
  FFF2FF27  1A                bne.s   loc_FFF2FF31  ; XREF OUT: 0xFFF2FF31:loc_FFF2FF31
  FFF2FF28  FB422BEAF9FF      mov.l   #aM_2, r4; "m"  ; XREF OUT: 0xFFF9EA2B:aM_2
  FFF2FF2E  C043              mov.b   [r4], [r3]
  FFF2FF30  09                bra.s   loc_FFF2FF39  ; XREF OUT: 0xFFF2FF39:loc_FFF2FF39
loc_FFF2FF31:
  ; XREF IN: 0xFFF2FF27(Code_Near_Jump)
  FFF2FF31  FB422DEAF9FF      mov.l   #aFt_0, r4; "ft"  ; XREF OUT: 0xFFF9EA2D:aFt_0
  FFF2FF37  D043              mov.w   [r4], [r3]
loc_FFF2FF39:
  ; XREF IN: 0xFFF2FF30(Code_Near_Jump)
  FFF2FF39  66F4              mov.l   #0Fh, r4
  FFF2FF3B  754330            mov.l   #30h, r3 ; '0'
  FFF2FF3E  6682              mov.l   #8, r2
  FFF2FF40  EFB1              mov.l   r11, r1
  FFF2FF42  051181FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2FF46  622A              add     #2, r10
  FFF2FF48  5BA1              movu.b  r10, r1
  FFF2FF4A  3F6C0A            rtsd    #28h, r6-r12
