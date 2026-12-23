; ============================================================================
; Function: sub_271C8
; Address:  0x000271C8 - 0x00027260 (size=152 bytes, chunks=1)
; Callers (1):
;   <- 0x00027370 (sub_27260) [Code_Near_Call]
; Callees (1):
;   -> 0x000240D0 (sub_240D0) [Code_Near_Call]
; ============================================================================

sub_271C8:
  ; XREF IN: 0x00027370(Code_Near_Call)
  000271C8  5066              psh     T2
  000271CA  50D5              pshboth XAR5
  000271CC  50E5              pshboth XAR6
  000271CE  50F5              pshboth XAR7
  000271D0  EC01DE            amar    *AR0, XAR5
  000271D3  4EFB              aadd    #-5, SP
  000271D5  EC61FE            amar    *AR3, XAR7
  000271D8  EB04A5            mov     XAR2, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000271DB  EB00C5            mov     XAR4, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000271DE  3D06              || mov #0, T2
  000271E0  EC21EE            amar    *AR1, XAR6
loc_271E3:
  ; XREF IN: 0x0002724F(Code_Near_Jump)
  000271E3  80E314            mov     *AR7, *AR6+
  000271E6  A9E3              mov     *AR7+, AR1
  000271E8  040958            bcc     loc_27243, AR1 == #0  ; XREF OUT: 0x00027243:loc_27243
  000271EB  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000271EE  2361              || mov T2, AC1
  000271F0  5010              sftl    AC1, #1
  000271F2  4792              || bclr SATD
  000271F4  2410              add     AC1, AC0
  000271F6  900B              mov     AC0, XAR3
  000271F8  2264              mov     T2, T0
  000271FA  ED6108            mov     dbl(*AR3), AC0
  000271FD  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00027200  A56B              mov     *AR3(T0), T1
  00027202  4693              bset    SATD
  00027204  5C05              sfts    AC0, T1
  00027206  4404              mov     hi(AC0), T0
  00027208  040432            bcc     loc_2723D, T0 == #0  ; XREF OUT: 0x0002723D:loc_2723D
  0002720B  4692              bclr    SATD
  0002720D  3C05              mov     #0, T1
  0002720F  6C0240D0          call    sub_240D0  ; XREF OUT: 0x000240D0:sub_240D0
  00027213  3C01              mov     #0, AC1
  00027215  4693              bset    SATD
  00027217  11053F            || sfts AC0, #-1
  0002721A  7EA93411          or      #0A934h, AC1, AC1
  0002721E  4692              bclr    SATD
  00027220  3500              || neg AC0
  00027222  2610              sub     AC1, AC0
  00027224  04201C            bcc     loc_27243, AC0 < #0  ; XREF OUT: 0x00027243:loc_27243
  00027227  3C01              mov     #0, AC1
  00027229  7EFFFE11          or      #0FFFEh, AC1, AC1
  0002722D  121400            cmp     AC1 < AC0, TC1
  00027230  65E4              bcc     loc_2723D, TC1  ; XREF OUT: 0x0002723D:loc_2723D
  00027232  10050F            sfts    AC0, #15
  00027235  100500            sfts    AC0, #0
  00027238  E8A101            mov     rnd(hi(AC0)), *AR5
  0002723B  4A09              b       loc_27246  ; XREF OUT: 0x00027246:loc_27246
loc_2723D:
  ; XREF IN: 0x00027208(Code_Near_Jump), 0x00027230(Code_Near_Jump)
  0002723D  FBA17FFF          mov     #7FFFh, *AR5
  00027241  4A03              b       loc_27246  ; XREF OUT: 0x00027246:loc_27246
loc_27243:
  ; XREF IN: 0x000271E8(Code_Near_Jump), 0x00027224(Code_Near_Jump)
  00027243  E6A100            mov     #0, *AR5
loc_27246:
  ; XREF IN: 0x0002723B(Code_Near_Jump), 0x00027241(Code_Near_Jump)
  00027246  3C89              mov     #8, AR1
  00027248  4016              add     #1, T2
  0002724A  126490            cmp     T2 < AR1, TC1
  0002724D  B4A3              amar    *AR5+
  0002724F  046491            bcc     loc_271E3, TC1  ; XREF OUT: 0x000271E3:loc_271E3
  00027252  4E05              aadd    #5, SP
  00027254  50F4              popboth XAR7
  00027256  50E4              popboth XAR6
  00027258  50D4              popboth XAR5
  0002725A  5062              pop     T2
  0002725C  4692              bclr    SATD
  0002725E  4804              ret
