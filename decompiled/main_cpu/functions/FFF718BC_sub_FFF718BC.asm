; ============================================================================
; Function: sub_FFF718BC
; Address:  0xFFF718BC - 0xFFF71A5E (size=418 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF79E0F (sub_FFF79DEA) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
;   -> 0xFFF703B7 (sub_FFF703B7) [Code_Near_Call]
;   -> 0xFFF71378 (sub_FFF71378) [Code_Near_Call]
;   -> 0xFFF70E79 (sub_FFF70E79) [Code_Near_Call]
;   -> 0xFFF71441 (sub_FFF71441) [Code_Near_Call]
;   -> 0xFFF71491 (sub_FFF71491) [Code_Near_Call]
;   -> 0xFFF714F7 (sub_FFF714F7) [Code_Near_Call]
;   -> 0xFFF71556 (sub_FFF71556) [Code_Near_Call]
;   -> 0xFFF715A6 (sub_FFF715A6) [Code_Near_Call]
; ============================================================================

sub_FFF718BC:
  ; XREF IN: 0xFFF79E0F(Code_Near_Call)
  FFF718BC  6E6C              pushm   r6-r12
  FFF718BE  5B1A              movu.b  r1, r10
  FFF718C0  5F39              movu.w  r3, r9
  FFF718C2  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF718C8  EF48              mov.l   r4, r8
  FFF718CA  EF2B              mov.l   r2, r11
  FFF718CC  590720            movu.b  arg_0[sp], r7
  FFF718CF  660C              mov.l   #0, r12
  FFF718D1  443A              cmp     [r3], r10
  FFF718D3  290B              blt.b   loc_FFF718DE  ; XREF OUT: 0xFFF718DE:loc_FFF718DE
  FFF718D5  FB12008D21C0      mov.l   #-3FDE7300h, r1
  FFF718DB  386901            bra.w   loc_FFF71A44  ; XREF OUT: 0xFFF71A44:loc_FFF71A44
loc_FFF718DE:
  ; XREF IN: 0xFFF718D3(Code_Near_Jump)
  FFF718DE  6107              cmp     #0, r7
  FFF718E0  200E              beq.b   loc_FFF718EE  ; XREF OUT: 0xFFF718EE:loc_FFF718EE
  FFF718E2  6127              cmp     #2, r7
  FFF718E4  12                beq.s   loc_FFF718EE  ; XREF OUT: 0xFFF718EE:loc_FFF718EE
  FFF718E5  FB12009321C0      mov.l   #-3FDE6D00h, r1
  FFF718EB  385901            bra.w   loc_FFF71A44  ; XREF OUT: 0xFFF71A44:loc_FFF71A44
loc_FFF718EE:
  ; XREF IN: 0xFFF718E0(Code_Near_Jump), 0xFFF718E4(Code_Near_Jump)
  FFF718EE  6108              cmp     #0, r8
  FFF718F0  1A                bne.s   loc_FFF718FA  ; XREF OUT: 0xFFF718FA:loc_FFF718FA
  FFF718F1  FB12009821C0      mov.l   #-3FDE6800h, r1
  FFF718F7  384D01            bra.w   loc_FFF71A44  ; XREF OUT: 0xFFF71A44:loc_FFF71A44
loc_FFF718FA:
  ; XREF IN: 0xFFF718F0(Code_Near_Jump)
  FFF718FA  6109              cmp     #0, r9
  FFF718FC  3A4201            beq.w   loc_FFF71A3E  ; XREF OUT: 0xFFF71A3E:loc_FFF71A3E
  FFF718FF  EFA4              mov.l   r10, r4
  FFF71901  FB52CC2B0000      mov.l   #byte_2BCC, r5  ; XREF OUT: 0x00002BCC:byte_2BCC
  FFF71907  751414            mul     #14h, r4
  FFF7190A  4B45              add     r4, r5
  FFF7190C  EC54              mov.l   [r5], r4
  FFF7190E  FF23B9            add     r11, r9, r3
  FFF71911  6214              add     #1, r4
  FFF71913  4743              cmp     r4, r3
  FFF71915  2505              bleu.b  loc_FFF7191A  ; XREF OUT: 0xFFF7191A:loc_FFF7191A
  FFF71917  382701            bra.w   loc_FFF71A3E  ; XREF OUT: 0xFFF71A3E:loc_FFF71A3E
loc_FFF7191A:
  ; XREF IN: 0xFFF71915(Code_Near_Jump)
  FFF7191A  FB42B12B0100      mov.l   #byte_12BB1, r4  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF71920  FECA45            movu.b  [r10, r4], r5
  FFF71923  6105              cmp     #0, r5
  FFF71925  3A2901            beq.w   loc_FFF71A4E  ; XREF OUT: 0xFFF71A4E:loc_FFF71A4E
  FFF71928  FB42B22B0100      mov.l   #byte_12BB2, r4  ; XREF OUT: 0x00012BB2:byte_12BB2
  FFF7192E  FECA45            movu.b  [r10, r4], r5
  FFF71931  6105              cmp     #0, r5
  FFF71933  2016              beq.b   loc_FFF71949  ; XREF OUT: 0xFFF71949:loc_FFF71949
  FFF71935  6127              cmp     #2, r7
  FFF71937  2012              beq.b   loc_FFF71949  ; XREF OUT: 0xFFF71949:loc_FFF71949
  FFF71939  FB1200AE21C0      mov.l   #-3FDE5200h, r1
  FFF7193F  0506E9FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71943  FB16FC            mov.l   #-4, r1
  FFF71946  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF71949:
  ; XREF IN: 0xFFF71933(Code_Near_Jump), 0xFFF71937(Code_Near_Jump)
  FFF71949  EFA1              mov.l   r10, r1
  FFF7194B  056CEAFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF7194F  EFB2              mov.l   r11, r2
  FFF71951  EFA1              mov.l   r10, r1
  FFF71953  0525FAFF          bsr.a   sub_FFF71378  ; XREF OUT: 0xFFF71378:sub_FFF71378
  FFF71957  EF16              mov.l   r1, r6
  FFF71959  7501FB            cmp     #-5, r1
  FFF7195C  2062              beq.b   loc_FFF719BE  ; XREF OUT: 0xFFF719BE:loc_FFF719BE
  FFF7195E  6106              cmp     #0, r6
  FFF71960  2815              bge.b   loc_FFF71975  ; XREF OUT: 0xFFF71975:loc_FFF71975
  FFF71962  0517F5FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71966  EFA1              mov.l   r10, r1
  FFF71968  054FEAFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF7196C  FB1200F121C0      mov.l   #-3FDE0F00h, r1
  FFF71972  38A800            bra.w   loc_FFF71A1A  ; XREF OUT: 0xFFF71A1A:loc_FFF71A1A
loc_FFF71975:
  ; XREF IN: 0xFFF71960(Code_Near_Jump), 0xFFF7198E(Code_Near_Jump)
  FFF71975  6109              cmp     #0, r9
  FFF71977  2019              beq.b   loc_FFF71990  ; XREF OUT: 0xFFF71990:loc_FFF71990
  FFF71979  EF81              mov.l   r8, r1
  FFF7197B  EF72              mov.l   r7, r2
  FFF7197D  05C4FAFF          bsr.a   sub_FFF71441  ; XREF OUT: 0xFFF71441:sub_FFF71441
  FFF71981  711C00            add     #0, r1, r12
  FFF71984  290C              blt.b   loc_FFF71990  ; XREF OUT: 0xFFF71990:loc_FFF71990
  FFF71986  6019              sub     #1, r9
  FFF71988  5F99              movu.w  r9, r9
  FFF7198A  72880002          add     #200h, r8, r8
  FFF7198E  2EE7              bra.b   loc_FFF71975  ; XREF OUT: 0xFFF71975:loc_FFF71975
loc_FFF71990:
  ; XREF IN: 0xFFF71977(Code_Near_Jump), 0xFFF71984(Code_Near_Jump)
  FFF71990  0501FBFF          bsr.a   sub_FFF71491  ; XREF OUT: 0xFFF71491:sub_FFF71491
  FFF71994  EF16              mov.l   r1, r6
  FFF71996  6101              cmp     #0, r1
  FFF71998  2909              blt.b   loc_FFF719A1  ; XREF OUT: 0xFFF719A1:loc_FFF719A1
  FFF7199A  610C              cmp     #0, r12
  FFF7199C  2905              blt.b   loc_FFF719A1  ; XREF OUT: 0xFFF719A1:loc_FFF719A1
  FFF7199E  389500            bra.w   loc_FFF71A33  ; XREF OUT: 0xFFF71A33:loc_FFF71A33
loc_FFF719A1:
  ; XREF IN: 0xFFF71998(Code_Near_Jump), 0xFFF7199C(Code_Near_Jump)
  FFF719A1  05D8F4FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF719A5  EFA1              mov.l   r10, r1
  FFF719A7  0510EAFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF719AB  FB12000622C0      mov.l   #-3FDDFA00h, r1
  FFF719B1  0594E8FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF719B5  610C              cmp     #0, r12
  FFF719B7  2867              bge.b   loc_FFF71A1E  ; XREF OUT: 0xFFF71A1E:loc_FFF71A1E
  FFF719B9  EFC1              mov.l   r12, r1
  FFF719BB  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF719BE:
  ; XREF IN: 0xFFF7195C(Code_Near_Jump), 0xFFF71A2D(Code_Near_Jump)
  FFF719BE  6109              cmp     #0, r9
  FFF719C0  206F              beq.b   loc_FFF71A2F  ; XREF OUT: 0xFFF71A2F:loc_FFF71A2F
  FFF719C2  EFB2              mov.l   r11, r2
  FFF719C4  EFA1              mov.l   r10, r1
  FFF719C6  0531FBFF          bsr.a   sub_FFF714F7  ; XREF OUT: 0xFFF714F7:sub_FFF714F7
  FFF719CA  711600            add     #0, r1, r6
  FFF719CD  2814              bge.b   loc_FFF719E1  ; XREF OUT: 0xFFF719E1:loc_FFF719E1
  FFF719CF  05AAF4FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF719D3  EFA1              mov.l   r10, r1
  FFF719D5  05E2E9FF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF719D9  FB1200CA21C0      mov.l   #-3FDE3600h, r1
  FFF719DF  2E3B              bra.b   loc_FFF71A1A  ; XREF OUT: 0xFFF71A1A:loc_FFF71A1A
loc_FFF719E1:
  ; XREF IN: 0xFFF719CD(Code_Near_Jump)
  FFF719E1  EF81              mov.l   r8, r1
  FFF719E3  EF72              mov.l   r7, r2
  FFF719E5  0571FBFF          bsr.a   sub_FFF71556  ; XREF OUT: 0xFFF71556:sub_FFF71556
  FFF719E9  711600            add     #0, r1, r6
  FFF719EC  2814              bge.b   loc_FFF71A00  ; XREF OUT: 0xFFF71A00:loc_FFF71A00
  FFF719EE  058BF4FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF719F2  EFA1              mov.l   r10, r1
  FFF719F4  05C3E9FF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF719F8  FB1200D321C0      mov.l   #-3FDE2D00h, r1
  FFF719FE  2E1C              bra.b   loc_FFF71A1A  ; XREF OUT: 0xFFF71A1A:loc_FFF71A1A
loc_FFF71A00:
  ; XREF IN: 0xFFF719EC(Code_Near_Jump)
  FFF71A00  05A6FBFF          bsr.a   sub_FFF715A6  ; XREF OUT: 0xFFF715A6:sub_FFF715A6
  FFF71A04  EF16              mov.l   r1, r6
  FFF71A06  6101              cmp     #0, r1
  FFF71A08  281B              bge.b   loc_FFF71A23  ; XREF OUT: 0xFFF71A23:loc_FFF71A23
  FFF71A0A  056FF4FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71A0E  EFA1              mov.l   r10, r1
  FFF71A10  05A7E9FF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF71A14  FB1200DC21C0      mov.l   #-3FDE2400h, r1
loc_FFF71A1A:
  ; XREF IN: 0xFFF71972(Code_Near_Jump), 0xFFF719DF(Code_Near_Jump), 0xFFF719FE(Code_Near_Jump)
  FFF71A1A  052BE8FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
loc_FFF71A1E:
  ; XREF IN: 0xFFF719B7(Code_Near_Jump)
  FFF71A1E  EF61              mov.l   r6, r1
  FFF71A20  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF71A23:
  ; XREF IN: 0xFFF71A08(Code_Near_Jump)
  FFF71A23  6019              sub     #1, r9
  FFF71A25  5F99              movu.w  r9, r9
  FFF71A27  621B              add     #1, r11
  FFF71A29  72880002          add     #200h, r8, r8
  FFF71A2D  2E91              bra.b   loc_FFF719BE  ; XREF OUT: 0xFFF719BE:loc_FFF719BE
loc_FFF71A2F:
  ; XREF IN: 0xFFF719C0(Code_Near_Jump)
  FFF71A2F  054AF4FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
loc_FFF71A33:
  ; XREF IN: 0xFFF7199E(Code_Near_Jump)
  FFF71A33  EFA1              mov.l   r10, r1
  FFF71A35  0582E9FF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF71A39  6601              mov.l   #0, r1
  FFF71A3B  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF71A3E:
  ; XREF IN: 0xFFF718FC(Code_Near_Jump), 0xFFF71917(Code_Near_Jump)
  FFF71A3E  FB12009F21C0      mov.l   #-3FDE6100h, r1
loc_FFF71A44:
  ; XREF IN: 0xFFF718DB(Code_Near_Jump), 0xFFF718EB(Code_Near_Jump), 0xFFF718F7(Code_Near_Jump)
  FFF71A44  0501E8FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71A48  FB16FF            mov.l   #-1, r1
  FFF71A4B  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF71A4E:
  ; XREF IN: 0xFFF71925(Code_Near_Jump)
  FFF71A4E  FB1200A621C0      mov.l   #-3FDE5A00h, r1
  FFF71A54  05F1E7FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71A58  FB16F9            mov.l   #-7, r1
  FFF71A5B  3F6C07            rtsd    #1Ch, r6-r12
