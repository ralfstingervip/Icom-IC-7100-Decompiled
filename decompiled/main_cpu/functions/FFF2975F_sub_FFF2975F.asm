; ============================================================================
; Function: sub_FFF2975F
; Address:  0xFFF2975F - 0xFFF29901 (size=418 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF29407 (sub_FFF29371) [Code_Near_Call]
;   <- 0xFFF294D9 (sub_FFF29487) [Code_Near_Call]
; ============================================================================

sub_FFF2975F:
  ; XREF IN: 0xFFF29407(Code_Near_Call), 0xFFF294D9(Code_Near_Call)
  FFF2975F  6E6D              pushm   r6-r13
  FFF29761  60C0              sub     #0Ch, sp
  FFF29763  EF19              mov.l   r1, r9
  FFF29765  590D30            movu.b  0Ch+arg_0[sp], r13
  FFF29768  590131            movu.b  0Ch+arg_1[sp], r1
  FFF2976B  5B33              movu.b  r3, r3
  FFF2976D  E303              mov.l   r3, 0Ch+var_C[sp]
  FFF2976F  EF4C              mov.l   r4, r12
  FFF29771  6608              mov.l   #0, r8
  FFF29773  FDC115            shll    #1, r1, r5
  FFF29776  71D4FF            add     #-1, r13, r4
  FFF29779  EF8A              mov.l   r8, r10
  FFF2977B  A00D              mov.l   r5, 0Ch+var_8[sp]
  FFF2977D  8204              mov.b   r4, 0Ch+var_4[sp]
  FFF2977F  EF27              mov.l   r2, r7
  FFF29781  386D01            bra.w   loc_FFF298EE  ; XREF OUT: 0xFFF298EE:loc_FFF298EE
loc_FFF29784:
  ; XREF IN: 0xFFF298F3(Code_Near_Jump)
  FFF29784  EC0E              mov.l   0Ch+var_C[sp], r14
  FFF29786  EC94              mov.l   [r9], r4
  FFF29788  ED9201            mov.l   4[r9], r2
  FFF2978B  611E              cmp     #1, r14
  FFF2978D  2015              beq.b   loc_FFF297A2  ; XREF OUT: 0xFFF297A2:loc_FFF297A2
  FFF2978F  740480C3C901      cmp     #1C9C380h, r4
  FFF29795  230D              bltu.b  loc_FFF297A2  ; XREF OUT: 0xFFF297A2:loc_FFF297A2
  FFF29797  74047F5B7504      cmp     #4755B7Fh, r4
  FFF2979D  2405              bgtu.b  loc_FFF297A2  ; XREF OUT: 0xFFF297A2:loc_FFF297A2
  FFF2979F  384D01            bra.w   loc_FFF298EC  ; XREF OUT: 0xFFF298EC:loc_FFF298EC
loc_FFF297A2:
  ; XREF IN: 0xFFF2978D(Code_Near_Jump), 0xFFF29795(Code_Near_Jump), 0xFFF2979D(Code_Near_Jump)
  FFF297A2  5BCC              movu.b  r12, r12
  FFF297A4  610C              cmp     #0, r12
  FFF297A6  19                bne.s   loc_FFF297AF  ; XREF OUT: 0xFFF297AF:loc_FFF297AF
  FFF297A7  7704582F50        cmp     #502F58h, r4
  FFF297AC  3A4001            beq.w   loc_FFF298EC  ; XREF OUT: 0xFFF298EC:loc_FFF298EC
loc_FFF297AF:
  ; XREF IN: 0xFFF297A6(Code_Near_Jump)
  FFF297AF  6111              cmp     #1, r1
  FFF297B1  12                beq.s   loc_FFF297BB  ; XREF OUT: 0xFFF297BB:loc_FFF297BB
  FFF297B2  740400990D04      cmp     #40D9900h, r4
  FFF297B8  3A3401            beq.w   loc_FFF298EC  ; XREF OUT: 0xFFF298EC:loc_FFF298EC
loc_FFF297BB:
  ; XREF IN: 0xFFF297B1(Code_Near_Jump)
  FFF297BB  6131              cmp     #3, r1
  FFF297BD  2905              blt.b   loc_FFF297C2  ; XREF OUT: 0xFFF297C2:loc_FFF297C2
  FFF297BF  38DD00            bra.w   loc_FFF2989C  ; XREF OUT: 0xFFF2989C:loc_FFF2989C
loc_FFF297C2:
  ; XREF IN: 0xFFF297BD(Code_Near_Jump)
  FFF297C2  ED0B01            mov.l   0Ch+var_8[sp], r11
  FFF297C5  6C2B              shll    #2, r11
  FFF297C7  6101              cmp     #0, r1
  FFF297C9  11                beq.s   loc_FFF297D2  ; XREF OUT: 0xFFF297D2:loc_FFF297D2
  FFF297CA  6636              mov.l   #3, r6
  FFF297CC  6111              cmp     #1, r1
  FFF297CE  202F              beq.b   loc_FFF297FD  ; XREF OUT: 0xFFF297FD:loc_FFF297FD
  FFF297D0  2E56              bra.b   loc_FFF29826  ; XREF OUT: 0xFFF29826:loc_FFF29826
loc_FFF297D2:
  ; XREF IN: 0xFFF297C9(Code_Near_Jump)
  FFF297D2  6626              mov.l   #2, r6
  FFF297D4  FBF26C51F8FF      mov.l   #unk_FFF8516C, r15  ; XREF OUT: 0xFFF8516C:unk_FFF8516C
loc_FFF297DA:
  ; XREF IN: 0xFFF297F9(Code_Near_Jump)
  FFF297DA  ECF5              mov.l   [r15], r5
  FFF297DC  4745              cmp     r4, r5
  FFF297DE  220A              bgeu.b  loc_FFF297E8  ; XREF OUT: 0xFFF297E8:loc_FFF297E8
  FFF297E0  0685F401          cmp     4[r15].l, r4
  FFF297E4  2204              bgeu.b  loc_FFF297E8  ; XREF OUT: 0xFFF297E8:loc_FFF297E8
  FFF297E6  EF54              mov.l   r5, r4
loc_FFF297E8:
  ; XREF IN: 0xFFF297DE(Code_Near_Jump), 0xFFF297E4(Code_Near_Jump)
  FFF297E8  4725              cmp     r2, r5
  FFF297EA  220B              bgeu.b  loc_FFF297F5  ; XREF OUT: 0xFFF297F5:loc_FFF297F5
  FFF297EC  EDF501            mov.l   4[r15], r5
  FFF297EF  4752              cmp     r5, r2
  FFF297F1  2204              bgeu.b  loc_FFF297F5  ; XREF OUT: 0xFFF297F5:loc_FFF297F5
  FFF297F3  EF52              mov.l   r5, r2
loc_FFF297F5:
  ; XREF IN: 0xFFF297EA(Code_Near_Jump), 0xFFF297F1(Code_Near_Jump)
  FFF297F5  628F              add     #8, r15
  FFF297F7  6016              sub     #1, r6
  FFF297F9  21E1              bne.b   loc_FFF297DA  ; XREF OUT: 0xFFF297DA:loc_FFF297DA
  FFF297FB  2E52              bra.b   loc_FFF2984D  ; XREF OUT: 0xFFF2984D:loc_FFF2984D
loc_FFF297FD:
  ; XREF IN: 0xFFF297CE(Code_Near_Jump)
  FFF297FD  FBF27C51F8FF      mov.l   #unk_FFF8517C, r15  ; XREF OUT: 0xFFF8517C:unk_FFF8517C
loc_FFF29803:
  ; XREF IN: 0xFFF29822(Code_Near_Jump)
  FFF29803  ECF5              mov.l   [r15], r5
  FFF29805  4745              cmp     r4, r5
  FFF29807  220A              bgeu.b  loc_FFF29811  ; XREF OUT: 0xFFF29811:loc_FFF29811
  FFF29809  0685F401          cmp     4[r15].l, r4
  FFF2980D  2204              bgeu.b  loc_FFF29811  ; XREF OUT: 0xFFF29811:loc_FFF29811
  FFF2980F  EF54              mov.l   r5, r4
loc_FFF29811:
  ; XREF IN: 0xFFF29807(Code_Near_Jump), 0xFFF2980D(Code_Near_Jump)
  FFF29811  4725              cmp     r2, r5
  FFF29813  220B              bgeu.b  loc_FFF2981E  ; XREF OUT: 0xFFF2981E:loc_FFF2981E
  FFF29815  EDF501            mov.l   4[r15], r5
  FFF29818  4752              cmp     r5, r2
  FFF2981A  2204              bgeu.b  loc_FFF2981E  ; XREF OUT: 0xFFF2981E:loc_FFF2981E
  FFF2981C  EF52              mov.l   r5, r2
loc_FFF2981E:
  ; XREF IN: 0xFFF29813(Code_Near_Jump), 0xFFF2981A(Code_Near_Jump)
  FFF2981E  628F              add     #8, r15
  FFF29820  6016              sub     #1, r6
  FFF29822  21E1              bne.b   loc_FFF29803  ; XREF OUT: 0xFFF29803:loc_FFF29803
  FFF29824  2E29              bra.b   loc_FFF2984D  ; XREF OUT: 0xFFF2984D:loc_FFF2984D
loc_FFF29826:
  ; XREF IN: 0xFFF297D0(Code_Near_Jump)
  FFF29826  FBF29451F8FF      mov.l   #unk_FFF85194, r15  ; XREF OUT: 0xFFF85194:unk_FFF85194
loc_FFF2982C:
  ; XREF IN: 0xFFF2984B(Code_Near_Jump)
  FFF2982C  ECF3              mov.l   [r15], r3
  FFF2982E  4743              cmp     r4, r3
  FFF29830  220A              bgeu.b  loc_FFF2983A  ; XREF OUT: 0xFFF2983A:loc_FFF2983A
  FFF29832  0685F401          cmp     4[r15].l, r4
  FFF29836  2204              bgeu.b  loc_FFF2983A  ; XREF OUT: 0xFFF2983A:loc_FFF2983A
  FFF29838  EF34              mov.l   r3, r4
loc_FFF2983A:
  ; XREF IN: 0xFFF29830(Code_Near_Jump), 0xFFF29836(Code_Near_Jump)
  FFF2983A  4723              cmp     r2, r3
  FFF2983C  220B              bgeu.b  loc_FFF29847  ; XREF OUT: 0xFFF29847:loc_FFF29847
  FFF2983E  EDF501            mov.l   4[r15], r5
  FFF29841  4752              cmp     r5, r2
  FFF29843  2204              bgeu.b  loc_FFF29847  ; XREF OUT: 0xFFF29847:loc_FFF29847
  FFF29845  EF52              mov.l   r5, r2
loc_FFF29847:
  ; XREF IN: 0xFFF2983C(Code_Near_Jump), 0xFFF29843(Code_Near_Jump)
  FFF29847  628F              add     #8, r15
  FFF29849  6016              sub     #1, r6
  FFF2984B  21E1              bne.b   loc_FFF2982C  ; XREF OUT: 0xFFF2982C:loc_FFF2982C
loc_FFF2984D:
  ; XREF IN: 0xFFF297FB(Code_Near_Jump), 0xFFF29824(Code_Near_Jump)
  FFF2984D  FBF2AC51F8FF      mov.l   #unk_FFF851AC, r15  ; XREF OUT: 0xFFF851AC:unk_FFF851AC
  FFF29853  4BBF              add     r11, r15
  FFF29855  ECF5              mov.l   [r15], r5
  FFF29857  4745              cmp     r4, r5
  FFF29859  220A              bgeu.b  loc_FFF29863  ; XREF OUT: 0xFFF29863:loc_FFF29863
  FFF2985B  0685F401          cmp     4[r15].l, r4
  FFF2985F  2204              bgeu.b  loc_FFF29863  ; XREF OUT: 0xFFF29863:loc_FFF29863
  FFF29861  EF54              mov.l   r5, r4
loc_FFF29863:
  ; XREF IN: 0xFFF29859(Code_Near_Jump), 0xFFF2985F(Code_Near_Jump)
  FFF29863  4725              cmp     r2, r5
  FFF29865  220B              bgeu.b  loc_FFF29870  ; XREF OUT: 0xFFF29870:loc_FFF29870
  FFF29867  EDF501            mov.l   4[r15], r5
  FFF2986A  4752              cmp     r5, r2
  FFF2986C  2204              bgeu.b  loc_FFF29870  ; XREF OUT: 0xFFF29870:loc_FFF29870
  FFF2986E  EF52              mov.l   r5, r2
loc_FFF29870:
  ; XREF IN: 0xFFF29865(Code_Near_Jump), 0xFFF2986C(Code_Near_Jump)
  FFF29870  6121              cmp     #2, r1
  FFF29872  FCDB50            sceq.l  r5
  FFF29875  6C15              shll    #1, r5
  FFF29877  FBF2C451F8FF      mov.l   #unk_FFF851C4, r15  ; XREF OUT: 0xFFF851C4:unk_FFF851C4
  FFF2987D  6C25              shll    #2, r5
  FFF2987F  4B5F              add     r5, r15
  FFF29881  ECF3              mov.l   [r15], r3
  FFF29883  4743              cmp     r4, r3
  FFF29885  220A              bgeu.b  loc_FFF2988F  ; XREF OUT: 0xFFF2988F:loc_FFF2988F
  FFF29887  0685F401          cmp     4[r15].l, r4
  FFF2988B  2204              bgeu.b  loc_FFF2988F  ; XREF OUT: 0xFFF2988F:loc_FFF2988F
  FFF2988D  EF34              mov.l   r3, r4
loc_FFF2988F:
  ; XREF IN: 0xFFF29885(Code_Near_Jump), 0xFFF2988B(Code_Near_Jump)
  FFF2988F  4723              cmp     r2, r3
  FFF29891  220B              bgeu.b  loc_FFF2989C  ; XREF OUT: 0xFFF2989C:loc_FFF2989C
  FFF29893  EDF501            mov.l   4[r15], r5
  FFF29896  4752              cmp     r5, r2
  FFF29898  2204              bgeu.b  loc_FFF2989C  ; XREF OUT: 0xFFF2989C:loc_FFF2989C
  FFF2989A  EF52              mov.l   r5, r2
loc_FFF2989C:
  ; XREF IN: 0xFFF297BF(Code_Near_Jump), 0xFFF29891(Code_Near_Jump), 0xFFF29898(Code_Near_Jump)
  FFF2989C  611D              cmp     #1, r13
  FFF2989E  15                beq.s   loc_FFF298A3  ; XREF OUT: 0xFFF298A3:loc_FFF298A3
  FFF2989F  612D              cmp     #2, r13
  FFF298A1  212C              bne.b   loc_FFF298CD  ; XREF OUT: 0xFFF298CD:loc_FFF298CD
loc_FFF298A3:
  ; XREF IN: 0xFFF2989E(Code_Near_Jump)
  FFF298A3  590E08            movu.b  0Ch+var_4[sp], r14
  FFF298A6  FBF25C51F8FF      mov.l   #unk_FFF8515C, r15  ; XREF OUT: 0xFFF8515C:unk_FFF8515C
  FFF298AC  6C1E              shll    #1, r14
  FFF298AE  6C2E              shll    #2, r14
  FFF298B0  4BEF              add     r14, r15
  FFF298B2  ECF5              mov.l   [r15], r5
  FFF298B4  4745              cmp     r4, r5
  FFF298B6  220A              bgeu.b  loc_FFF298C0  ; XREF OUT: 0xFFF298C0:loc_FFF298C0
  FFF298B8  0685F401          cmp     4[r15].l, r4
  FFF298BC  2204              bgeu.b  loc_FFF298C0  ; XREF OUT: 0xFFF298C0:loc_FFF298C0
  FFF298BE  EF54              mov.l   r5, r4
loc_FFF298C0:
  ; XREF IN: 0xFFF298B6(Code_Near_Jump), 0xFFF298BC(Code_Near_Jump)
  FFF298C0  4725              cmp     r2, r5
  FFF298C2  220B              bgeu.b  loc_FFF298CD  ; XREF OUT: 0xFFF298CD:loc_FFF298CD
  FFF298C4  EDF501            mov.l   4[r15], r5
  FFF298C7  4752              cmp     r5, r2
  FFF298C9  2204              bgeu.b  loc_FFF298CD  ; XREF OUT: 0xFFF298CD:loc_FFF298CD
  FFF298CB  EF52              mov.l   r5, r2
loc_FFF298CD:
  ; XREF IN: 0xFFF298A1(Code_Near_Jump), 0xFFF298C2(Code_Near_Jump), 0xFFF298C9(Code_Near_Jump)
  FFF298CD  5BAA              movu.b  r10, r10
  FFF298CF  610A              cmp     #0, r10
  FFF298D1  2010              beq.b   loc_FFF298E1  ; XREF OUT: 0xFFF298E1:loc_FFF298E1
  FFF298D3  718501            add     #1, r8, r5
  FFF298D6  4745              cmp     r4, r5
  FFF298D8  200E              beq.b   loc_FFF298E6  ; XREF OUT: 0xFFF298E6:loc_FFF298E6
  FFF298DA  4784              cmp     r8, r4
  FFF298DC  250A              bleu.b  loc_FFF298E6  ; XREF OUT: 0xFFF298E6:loc_FFF298E6
  FFF298DE  FD2278            mov.l   r8, [r7+]
loc_FFF298E1:
  ; XREF IN: 0xFFF298D1(Code_Near_Jump)
  FFF298E1  621A              add     #1, r10
  FFF298E3  FD2274            mov.l   r4, [r7+]
loc_FFF298E6:
  ; XREF IN: 0xFFF298D8(Code_Near_Jump), 0xFFF298DC(Code_Near_Jump)
  FFF298E6  4728              cmp     r2, r8
  FFF298E8  2204              bgeu.b  loc_FFF298EC  ; XREF OUT: 0xFFF298EC:loc_FFF298EC
  FFF298EA  EF28              mov.l   r2, r8
loc_FFF298EC:
  ; XREF IN: 0xFFF2979F(Code_Near_Jump), 0xFFF297AC(Code_Near_Jump), 0xFFF297B8(Code_Near_Jump), 0xFFF298E8(Code_Near_Jump)
  FFF298EC  6289              add     #8, r9
loc_FFF298EE:
  ; XREF IN: 0xFFF29781(Code_Near_Jump)
  FFF298EE  5895              movu.b  [r9], r5
  FFF298F0  7555FF            cmp     #-1, r5
  FFF298F3  3B91FE            bne.w   loc_FFF29784  ; XREF OUT: 0xFFF29784:loc_FFF29784
  FFF298F6  E378              mov.l   r8, [r7]
  FFF298F8  F97601FF          mov.l   #-1, 4[r7]
  FFF298FC  5BA1              movu.b  r10, r1
  FFF298FE  3F6D0B            rtsd    #2Ch, r6-r13
