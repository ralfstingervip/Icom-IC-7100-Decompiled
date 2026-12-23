; ============================================================================
; Function: sub_FFF7220D
; Address:  0xFFF7220D - 0xFFF72370 (size=355 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF723A4 (sub_FFF72370) [Code_Near_Call]
;   <- 0xFFF723BF (sub_FFF72370) [Code_Near_Call]
;   <- 0xFFF72BFD (sub_FFF72BE0) [Code_Near_Call]
;   <- 0xFFF72C3C (sub_FFF72BE0) [Code_Near_Call]
;   <- 0xFFF72F47 (sub_FFF72F1A) [Code_Near_Call]
;   <- 0xFFF72F8E (sub_FFF72F1A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF7220D:
  ; XREF IN: 0xFFF723A4(Code_Near_Call), 0xFFF723BF(Code_Near_Call), 0xFFF72BFD(Code_Near_Call), 0xFFF72C3C(Code_Near_Call), 0xFFF72F47(Code_Near_Call), 0xFFF72F8E(Code_Near_Call)
  FFF7220D  6E6C              pushm   r6-r12
  FFF7220F  60C0              sub     #0Ch, sp
  FFF72211  A00C              mov.l   r4, 0Ch+var_8[sp]
  FFF72213  EF3C              mov.l   r3, r12
  FFF72215  EF2A              mov.l   r2, r10
  FFF72217  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF72219  AF97              mov.l   78h[r1], r7
  FFF7221B  6102              cmp     #0, r2
  FFF7221D  2A05              bgt.b   loc_FFF72222  ; XREF OUT: 0xFFF72222:loc_FFF72222
  FFF7221F  382B01            bra.w   loc_FFF7234A  ; XREF OUT: 0xFFF7234A:loc_FFF7234A
loc_FFF72222:
  ; XREF IN: 0xFFF7221D(Code_Near_Jump)
  FFF72222  06857A14          cmp     50h[r7].l, r10
  FFF72226  2905              blt.b   locret_FFF7222B  ; XREF OUT: 0xFFF7222B:locret_FFF7222B
  FFF72228  382201            bra.w   loc_FFF7234A  ; XREF OUT: 0xFFF7234A:loc_FFF7234A
locret_FFF7222B:
  ; XREF IN: 0xFFF72226(Code_Near_Jump)
  FFF7222B  AF75              mov.l   70h[r7], r5
  FFF7222D  FDC2A3            shll    #2, r10, r3
  FFF72230  6135              cmp     #3, r5
  FFF72232  2011              beq.b   loc_FFF72243  ; XREF OUT: 0xFFF72243:loc_FFF72243
  FFF72234  FDC1A3            shll    #1, r10, r3
  FFF72237  6125              cmp     #2, r5
  FFF72239  12                beq.s   loc_FFF72243  ; XREF OUT: 0xFFF72243:loc_FFF72243
  FFF7223A  EFA5              mov.l   r10, r5
  FFF7223C  FD748502          div     #2, r5
  FFF72240  FF23A5            add     r10, r5, r3
loc_FFF72243:
  ; XREF IN: 0xFFF72232(Code_Near_Jump), 0xFFF72239(Code_Near_Jump)
  FFF72243  AA8C              mov.l   0Ch+arg_0[sp], r4
  FFF72245  ED7526            mov.l   98h[r7], r5
  FFF72248  068D7408          mul     20h[r7].l, r4
  FFF7224C  06C97409          add     12h[r7].uw, r4
  FFF72250  FD6254            shll    r5, r4
  FFF72253  FF2843            add     r4, r3, r8
  FFF72256  AFFD              mov.l   7Ch[r7], r5
  FFF72258  EF8B              mov.l   r8, r11
  FFF7225A  FD605B            shlr    r5, r11
  FFF7225D  6613              mov.l   #1, r3
  FFF7225F  EFC4              mov.l   r12, r4
  FFF72261  EFB2              mov.l   r11, r2
  FFF72263  3952FE            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF72266  711600            add     #0, r1, r6
  FFF72269  3BE500            bne.w   loc_FFF7234E  ; XREF OUT: 0xFFF7234E:loc_FFF7234E
  FFF7226C  ED7523            mov.l   8Ch[r7], r5
  FFF7226F  EDC901            mov.l   4[r12], r9
  FFF72272  6015              sub     #1, r5
  FFF72274  ED0E01            mov.l   0Ch+var_8[sp], r14
  FFF72277  5358              and     r5, r8
  FFF72279  EFC1              mov.l   r12, r1
  FFF7227B  4B89              add     r8, r9
  FFF7227D  ECE6              mov.l   [r14], r6
  FFF7227F  05065100          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF72283  FB5A2004          mov.l   #420h, r5
  FFF72287  611A              cmp     #1, r10
  FFF72289  15                beq.s   loc_FFF7228E  ; XREF OUT: 0xFFF7228E:loc_FFF7228E
  FFF7228A  FB5A0004          mov.l   #400h, r5
loc_FFF7228E:
  ; XREF IN: 0xFFF72289(Code_Near_Jump)
  FFF7228E  9105              mov.w   r5, 0Ch+var_4[sp]
  FFF72290  AF75              mov.l   70h[r7], r5
  FFF72292  6115              cmp     #1, r5
  FFF72294  202E              beq.b   loc_FFF722C2  ; XREF OUT: 0xFFF722C2:loc_FFF722C2
  FFF72296  6135              cmp     #3, r5
  FFF72298  1C                bne.s   loc_FFF7229C  ; XREF OUT: 0xFFF7229C:loc_FFF7229C
  FFF72299  6635              mov.l   #3, r5
  FFF7229B  0B                bra.s   loc_FFF7229E  ; XREF OUT: 0xFFF7229E:loc_FFF7229E
loc_FFF7229C:
  ; XREF IN: 0xFFF72298(Code_Near_Jump)
  FFF7229C  6615              mov.l   #1, r5
loc_FFF7229E:
  ; XREF IN: 0xFFF7229B(Code_Near_Jump)
  FFF7229E  FF2395            add     r9, r5, r3
  FFF722A1  EF35              mov.l   r3, r5
  FFF722A3  6607              mov.l   #0, r7
  FFF722A5  0F                bra.s   loc_FFF722AC  ; XREF OUT: 0xFFF722AC:loc_FFF722AC
loc_FFF722A6:
  ; XREF IN: 0xFFF722AE(Code_Near_Jump)
  FFF722A6  6C87              shll    #8, r7
  FFF722A8  4857              add     [r5], r7
  FFF722AA  6015              sub     #1, r5
loc_FFF722AC:
  ; XREF IN: 0xFFF722A5(Code_Near_Jump)
  FFF722AC  4795              cmp     r9, r5
  FFF722AE  22F8              bgeu.b  loc_FFF722A6  ; XREF OUT: 0xFFF722A6:loc_FFF722A6
  FFF722B0  EF94              mov.l   r9, r4
loc_FFF722B2:
  ; XREF IN: 0xFFF722C0(Code_Near_Jump)
  FFF722B2  4734              cmp     r3, r4
  FFF722B4  2505              bleu.b  loc_FFF722B9  ; XREF OUT: 0xFFF722B9:loc_FFF722B9
  FFF722B6  38A800            bra.w   loc_FFF7235E  ; XREF OUT: 0xFFF7235E:loc_FFF7235E
loc_FFF722B9:
  ; XREF IN: 0xFFF722B4(Code_Near_Jump)
  FFF722B9  EF65              mov.l   r6, r5
  FFF722BB  FD2045            mov.b   r5, [r4+]
  FFF722BE  6886              shlr    #8, r6
  FFF722C0  2EF2              bra.b   loc_FFF722B2  ; XREF OUT: 0xFFF722B2:loc_FFF722B2
loc_FFF722C2:
  ; XREF IN: 0xFFF72294(Code_Near_Jump)
  FFF722C2  FDC465            shll    #4, r6, r5
  FFF722C5  641A              and     #1, r10
  FFF722C7  1F                bne.s   loc_FFF722CE  ; XREF OUT: 0xFFF722CE:loc_FFF722CE
  FFF722C8  7626FF0F          and     #0FFFh, r6
  FFF722CC  EF65              mov.l   r6, r5
loc_FFF722CE:
  ; XREF IN: 0xFFF722C7(Code_Near_Jump)
  FFF722CE  6218              add     #1, r8
  FFF722D0  EF57              mov.l   r5, r7
  FFF722D2  0685C802          cmp     8[r12].l, r8
  FFF722D6  2820              bge.b   loc_FFF722F6  ; XREF OUT: 0xFFF722F6:loc_FFF722F6
  FFF722D8  599801            movu.b  1[r9], r8
  FFF722DB  FB5E00F000        mov.l   #byte_F000, r5  ; XREF OUT: 0x0000F000:byte_F000
  FFF722E0  6C88              shll    #8, r8
  FFF722E2  4898              add     [r9], r8
  FFF722E4  610A              cmp     #0, r10
  FFF722E6  13                beq.s   loc_FFF722E9  ; XREF OUT: 0xFFF722E9:loc_FFF722E9
  FFF722E7  66F5              mov.l   #0Fh, r5
loc_FFF722E9:
  ; XREF IN: 0xFFF722E6(Code_Near_Jump)
  FFF722E9  5385              and     r8, r5
  FFF722EB  5757              or      r5, r7
  FFF722ED  C397              mov.b   r7, [r9]
  FFF722EF  6887              shlr    #8, r7
  FFF722F1  C79701            mov.b   r7, 1[r9]
  FFF722F4  2E47              bra.b   loc_FFF7233B  ; XREF OUT: 0xFFF7233B:loc_FFF7233B
loc_FFF722F6:
  ; XREF IN: 0xFFF722D6(Code_Near_Jump)
  FFF722F6  5898              movu.b  [r9], r8
  FFF722F8  610A              cmp     #0, r10
  FFF722FA  17                beq.s   loc_FFF72301  ; XREF OUT: 0xFFF72301:loc_FFF72301
  FFF722FB  EF85              mov.l   r8, r5
  FFF722FD  64F5              and     #0Fh, r5
  FFF722FF  5757              or      r5, r7
loc_FFF72301:
  ; XREF IN: 0xFFF722FA(Code_Near_Jump)
  FFF72301  B902              movu.w  0Ch+var_4[sp], r2
  FFF72303  C397              mov.b   r7, [r9]
  FFF72305  EFC1              mov.l   r12, r1
  FFF72307  05995000          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF7230B  EC01              mov.l   0Ch+var_C[sp], r1
  FFF7230D  71B201            add     #1, r11, r2
  FFF72310  6613              mov.l   #1, r3
  FFF72312  EFC4              mov.l   r12, r4
  FFF72314  39A1FD            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF72317  711600            add     #0, r1, r6
  FFF7231A  2134              bne.b   loc_FFF7234E  ; XREF OUT: 0xFFF7234E:loc_FFF7234E
  FFF7231C  EFC1              mov.l   r12, r1
  FFF7231E  05675000          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF72322  EDC401            mov.l   4[r12], r4
  FFF72325  5845              movu.b  [r4], r5
  FFF72327  6C85              shll    #8, r5
  FFF72329  5758              or      r5, r8
  FFF7232B  610A              cmp     #0, r10
  FFF7232D  1A                bne.s   loc_FFF72337  ; XREF OUT: 0xFFF72337:loc_FFF72337
  FFF7232E  EF85              mov.l   r8, r5
  FFF72330  772500F000        and     #0F000h, r5
  FFF72335  5757              or      r5, r7
loc_FFF72337:
  ; XREF IN: 0xFFF7232D(Code_Near_Jump)
  FFF72337  6887              shlr    #8, r7
  FFF72339  C347              mov.b   r7, [r4]
loc_FFF7233B:
  ; XREF IN: 0xFFF722F4(Code_Near_Jump)
  FFF7233B  FD8487            shlr    #4, r8, r7
  FFF7233E  610A              cmp     #0, r10
  FFF72340  211E              bne.b   loc_FFF7235E  ; XREF OUT: 0xFFF7235E:loc_FFF7235E
  FFF72342  7628FF0F          and     #0FFFh, r8
  FFF72346  EF87              mov.l   r8, r7
  FFF72348  2E16              bra.b   loc_FFF7235E  ; XREF OUT: 0xFFF7235E:loc_FFF7235E
loc_FFF7234A:
  ; XREF IN: 0xFFF7221F(Code_Near_Jump), 0xFFF72228(Code_Near_Jump)
  FFF7234A  FB6AFDB9          mov.l   #-4603h, r6
loc_FFF7234E:
  ; XREF IN: 0xFFF72269(Code_Near_Jump), 0xFFF7231A(Code_Near_Jump)
  FFF7234E  ECC5              mov.l   [r12], r5
  FFF72350  6105              cmp     #0, r5
  FFF72352  17                beq.s   loc_FFF72359  ; XREF OUT: 0xFFF72359:loc_FFF72359
  FFF72353  EFC1              mov.l   r12, r1
  FFF72355  05984F00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF72359:
  ; XREF IN: 0xFFF72352(Code_Near_Jump)
  FFF72359  EF61              mov.l   r6, r1
  FFF7235B  3F6C0A            rtsd    #28h, r6-r12 ; '('
loc_FFF7235E:
  ; XREF IN: 0xFFF722B6(Code_Near_Jump), 0xFFF72340(Code_Near_Jump), 0xFFF72348(Code_Near_Jump)
  FFF7235E  B902              movu.w  0Ch+var_4[sp], r2
  FFF72360  EFC1              mov.l   r12, r1
  FFF72362  053E5000          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF72366  ED0E01            mov.l   0Ch+var_8[sp], r14
  FFF72369  6601              mov.l   #0, r1
  FFF7236B  E3E7              mov.l   r7, [r14]
  FFF7236D  3F6C0A            rtsd    #28h, r6-r12
