; ============================================================================
; Function: sub_FFF71742
; Address:  0xFFF71742 - 0xFFF718BC (size=378 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF60F47 (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF79D39 (sub_FFF79CFD) [Code_Near_Call]
;   <- 0xFFF79DD4 (sub_FFF79DAF) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF703B7 (sub_FFF703B7) [Code_Near_Call]
;   -> 0xFFF711A1 (sub_FFF711A1) [Code_Near_Call]
;   -> 0xFFF70E79 (sub_FFF70E79) [Code_Near_Call]
;   -> 0xFFF71245 (sub_FFF71245) [Code_Near_Call]
;   -> 0xFFF712B7 (sub_FFF712B7) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
;   -> 0xFFF71302 (sub_FFF71302) [Code_Near_Call]
;   -> 0xFFF71349 (sub_FFF71349) [Code_Near_Call]
; ============================================================================

sub_FFF71742:
  ; XREF IN: 0xFFF60F47(Code_Near_Call), 0xFFF79D39(Code_Near_Call), 0xFFF79DD4(Code_Near_Call)
  FFF71742  6E6C              pushm   r6-r12
  FFF71744  5B1A              movu.b  r1, r10
  FFF71746  5F39              movu.w  r3, r9
  FFF71748  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF7174E  EF48              mov.l   r4, r8
  FFF71750  EF2B              mov.l   r2, r11
  FFF71752  590720            movu.b  arg_0[sp], r7
  FFF71755  660C              mov.l   #0, r12
  FFF71757  443A              cmp     [r3], r10
  FFF71759  290B              blt.b   loc_FFF71764  ; XREF OUT: 0xFFF71764:loc_FFF71764
  FFF7175B  FB1200E920C0      mov.l   #-3FDF1700h, r1
  FFF71761  384101            bra.w   loc_FFF718A2  ; XREF OUT: 0xFFF718A2:loc_FFF718A2
loc_FFF71764:
  ; XREF IN: 0xFFF71759(Code_Near_Jump)
  FFF71764  6107              cmp     #0, r7
  FFF71766  3B3601            bne.w   loc_FFF7189C  ; XREF OUT: 0xFFF7189C:loc_FFF7189C
  FFF71769  6108              cmp     #0, r8
  FFF7176B  3A3101            beq.w   loc_FFF7189C  ; XREF OUT: 0xFFF7189C:loc_FFF7189C
  FFF7176E  6109              cmp     #0, r9
  FFF71770  3A2501            beq.w   loc_FFF71895  ; XREF OUT: 0xFFF71895:loc_FFF71895
  FFF71773  EFA4              mov.l   r10, r4
  FFF71775  FB52CC2B0000      mov.l   #byte_2BCC, r5  ; XREF OUT: 0x00002BCC:byte_2BCC
  FFF7177B  751414            mul     #14h, r4
  FFF7177E  4B45              add     r4, r5
  FFF71780  EC54              mov.l   [r5], r4
  FFF71782  FF23B9            add     r11, r9, r3
  FFF71785  6214              add     #1, r4
  FFF71787  4743              cmp     r4, r3
  FFF71789  2505              bleu.b  loc_FFF7178E  ; XREF OUT: 0xFFF7178E:loc_FFF7178E
  FFF7178B  380A01            bra.w   loc_FFF71895  ; XREF OUT: 0xFFF71895:loc_FFF71895
loc_FFF7178E:
  ; XREF IN: 0xFFF71789(Code_Near_Jump)
  FFF7178E  FB42B12B0100      mov.l   #byte_12BB1, r4  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF71794  FECA45            movu.b  [r10, r4], r5
  FFF71797  6105              cmp     #0, r5
  FFF71799  3A1301            beq.w   loc_FFF718AC  ; XREF OUT: 0xFFF718AC:loc_FFF718AC
  FFF7179C  EFA1              mov.l   r10, r1
  FFF7179E  0519ECFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF717A2  EFB2              mov.l   r11, r2
  FFF717A4  EFA1              mov.l   r10, r1
  FFF717A6  05FBF9FF          bsr.a   sub_FFF711A1  ; XREF OUT: 0xFFF711A1:sub_FFF711A1
  FFF717AA  EF16              mov.l   r1, r6
  FFF717AC  7501FB            cmp     #-5, r1
  FFF717AF  2064              beq.b   loc_FFF71813  ; XREF OUT: 0xFFF71813:loc_FFF71813
  FFF717B1  6106              cmp     #0, r6
  FFF717B3  2815              bge.b   loc_FFF717C8  ; XREF OUT: 0xFFF717C8:loc_FFF717C8
  FFF717B5  05C4F6FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF717B9  EFA1              mov.l   r10, r1
  FFF717BB  05FCEBFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF717BF  FB12004121C0      mov.l   #-3FDEBF00h, r1
  FFF717C5  38AC00            bra.w   loc_FFF71871  ; XREF OUT: 0xFFF71871:loc_FFF71871
loc_FFF717C8:
  ; XREF IN: 0xFFF717B3(Code_Near_Jump), 0xFFF717E3(Code_Near_Jump)
  FFF717C8  6109              cmp     #0, r9
  FFF717CA  201B              beq.b   loc_FFF717E5  ; XREF OUT: 0xFFF717E5:loc_FFF717E5
  FFF717CC  EF82              mov.l   r8, r2
  FFF717CE  EFA1              mov.l   r10, r1
  FFF717D0  EF73              mov.l   r7, r3
  FFF717D2  0573FAFF          bsr.a   sub_FFF71245  ; XREF OUT: 0xFFF71245:sub_FFF71245
  FFF717D6  711C00            add     #0, r1, r12
  FFF717D9  290C              blt.b   loc_FFF717E5  ; XREF OUT: 0xFFF717E5:loc_FFF717E5
  FFF717DB  6019              sub     #1, r9
  FFF717DD  5F99              movu.w  r9, r9
  FFF717DF  72880002          add     #200h, r8, r8
  FFF717E3  2EE5              bra.b   loc_FFF717C8  ; XREF OUT: 0xFFF717C8:loc_FFF717C8
loc_FFF717E5:
  ; XREF IN: 0xFFF717CA(Code_Near_Jump), 0xFFF717D9(Code_Near_Jump)
  FFF717E5  05D2FAFF          bsr.a   sub_FFF712B7  ; XREF OUT: 0xFFF712B7:sub_FFF712B7
  FFF717E9  EF16              mov.l   r1, r6
  FFF717EB  6101              cmp     #0, r1
  FFF717ED  2909              blt.b   loc_FFF717F6  ; XREF OUT: 0xFFF717F6:loc_FFF717F6
  FFF717EF  610C              cmp     #0, r12
  FFF717F1  2905              blt.b   loc_FFF717F6  ; XREF OUT: 0xFFF717F6:loc_FFF717F6
  FFF717F3  389700            bra.w   loc_FFF7188A  ; XREF OUT: 0xFFF7188A:loc_FFF7188A
loc_FFF717F6:
  ; XREF IN: 0xFFF717ED(Code_Near_Jump), 0xFFF717F1(Code_Near_Jump)
  FFF717F6  0583F6FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF717FA  EFA1              mov.l   r10, r1
  FFF717FC  05BBEBFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF71800  FB12005621C0      mov.l   #-3FDEAA00h, r1
  FFF71806  053FEAFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7180A  610C              cmp     #0, r12
  FFF7180C  2869              bge.b   loc_FFF71875  ; XREF OUT: 0xFFF71875:loc_FFF71875
  FFF7180E  EFC1              mov.l   r12, r1
  FFF71810  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF71813:
  ; XREF IN: 0xFFF717AF(Code_Near_Jump), 0xFFF71884(Code_Near_Jump)
  FFF71813  6109              cmp     #0, r9
  FFF71815  2071              beq.b   loc_FFF71886  ; XREF OUT: 0xFFF71886:loc_FFF71886
  FFF71817  EFB2              mov.l   r11, r2
  FFF71819  EFA1              mov.l   r10, r1
  FFF7181B  05E7FAFF          bsr.a   sub_FFF71302  ; XREF OUT: 0xFFF71302:sub_FFF71302
  FFF7181F  711600            add     #0, r1, r6
  FFF71822  2814              bge.b   loc_FFF71836  ; XREF OUT: 0xFFF71836:loc_FFF71836
  FFF71824  0555F6FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71828  EFA1              mov.l   r10, r1
  FFF7182A  058DEBFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF7182E  FB12001A21C0      mov.l   #-3FDEE600h, r1
  FFF71834  2E3D              bra.b   loc_FFF71871  ; XREF OUT: 0xFFF71871:loc_FFF71871
loc_FFF71836:
  ; XREF IN: 0xFFF71822(Code_Near_Jump)
  FFF71836  EF82              mov.l   r8, r2
  FFF71838  EFA1              mov.l   r10, r1
  FFF7183A  EF73              mov.l   r7, r3
  FFF7183C  0509FAFF          bsr.a   sub_FFF71245  ; XREF OUT: 0xFFF71245:sub_FFF71245
  FFF71840  711600            add     #0, r1, r6
  FFF71843  2814              bge.b   loc_FFF71857  ; XREF OUT: 0xFFF71857:loc_FFF71857
  FFF71845  0534F6FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71849  EFA1              mov.l   r10, r1
  FFF7184B  056CEBFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF7184F  FB12002321C0      mov.l   #-3FDEDD00h, r1
  FFF71855  2E1C              bra.b   loc_FFF71871  ; XREF OUT: 0xFFF71871:loc_FFF71871
loc_FFF71857:
  ; XREF IN: 0xFFF71843(Code_Near_Jump)
  FFF71857  05F2FAFF          bsr.a   sub_FFF71349  ; XREF OUT: 0xFFF71349:sub_FFF71349
  FFF7185B  EF16              mov.l   r1, r6
  FFF7185D  6101              cmp     #0, r1
  FFF7185F  281B              bge.b   loc_FFF7187A  ; XREF OUT: 0xFFF7187A:loc_FFF7187A
  FFF71861  0518F6FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71865  EFA1              mov.l   r10, r1
  FFF71867  0550EBFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF7186B  FB12002C21C0      mov.l   #-3FDED400h, r1
loc_FFF71871:
  ; XREF IN: 0xFFF717C5(Code_Near_Jump), 0xFFF71834(Code_Near_Jump), 0xFFF71855(Code_Near_Jump)
  FFF71871  05D4E9FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
loc_FFF71875:
  ; XREF IN: 0xFFF7180C(Code_Near_Jump)
  FFF71875  EF61              mov.l   r6, r1
  FFF71877  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF7187A:
  ; XREF IN: 0xFFF7185F(Code_Near_Jump)
  FFF7187A  6019              sub     #1, r9
  FFF7187C  5F99              movu.w  r9, r9
  FFF7187E  621B              add     #1, r11
  FFF71880  72880002          add     #200h, r8, r8
  FFF71884  2E8F              bra.b   loc_FFF71813  ; XREF OUT: 0xFFF71813:loc_FFF71813
loc_FFF71886:
  ; XREF IN: 0xFFF71815(Code_Near_Jump)
  FFF71886  05F3F5FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
loc_FFF7188A:
  ; XREF IN: 0xFFF717F3(Code_Near_Jump)
  FFF7188A  EFA1              mov.l   r10, r1
  FFF7188C  052BEBFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF71890  6601              mov.l   #0, r1
  FFF71892  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF71895:
  ; XREF IN: 0xFFF71770(Code_Near_Jump), 0xFFF7178B(Code_Near_Jump)
  FFF71895  FB1200F720C0      mov.l   #-3FDF0900h, r1
  FFF7189B  0F                bra.s   loc_FFF718A2  ; XREF OUT: 0xFFF718A2:loc_FFF718A2
loc_FFF7189C:
  ; XREF IN: 0xFFF71766(Code_Near_Jump), 0xFFF7176B(Code_Near_Jump)
  FFF7189C  FB1200F020C0      mov.l   #-3FDF1000h, r1
loc_FFF718A2:
  ; XREF IN: 0xFFF71761(Code_Near_Jump), 0xFFF7189B(Code_Near_Jump)
  FFF718A2  05A3E9FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF718A6  FB16FF            mov.l   #-1, r1
  FFF718A9  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF718AC:
  ; XREF IN: 0xFFF71799(Code_Near_Jump)
  FFF718AC  FB1200FE20C0      mov.l   #-3FDF0200h, r1
  FFF718B2  0593E9FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF718B6  FB16F9            mov.l   #-7, r1
  FFF718B9  3F6C07            rtsd    #1Ch, r6-r12
