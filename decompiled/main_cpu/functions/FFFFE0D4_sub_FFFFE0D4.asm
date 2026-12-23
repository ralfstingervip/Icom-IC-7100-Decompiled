; ============================================================================
; Function: sub_FFFFE0D4
; Address:  0xFFFFE0D4 - 0xFFFFE32D (size=601 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFE339 (sub_FFFFE32D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFE32D (sub_FFFFE32D) [Code_Near_Call]
; ============================================================================

sub_FFFFE0D4:
  ; XREF IN: 0xFFFFC4F8(Data_Offset), 0xFFFFC500(Data_Offset)
  FFFFE0D4  6611              mov.l   #1, r1
  FFFFE0D6  381902            bra.w   loc_FFFFE2EF  ; XREF OUT: 0xFFFFE2EF:loc_FFFFE2EF
loc_FFFFE0D9:
  ; XREF IN: 0xFFFFE245(Code_Near_Call)
  FFFFE0D9  09                bra.s   loc_FFFFE0E2  ; XREF OUT: 0xFFFFE0E2:loc_FFFFE0E2
loc_FFFFE0DA:
  ; XREF IN: 0xFFFFE0E4(Code_Near_Jump)
  FFFFE0DA  FD3825            movu.b  [r2+], r5
  FFFFE0DD  6013              sub     #1, r3
  FFFFE0DF  FD2015            mov.b   r5, [r1+]
loc_FFFFE0E2:
  ; XREF IN: 0xFFFFE0D9(Code_Near_Jump)
  FFFFE0E2  6103              cmp     #0, r3
  FFFFE0E4  21F6              bne.b   loc_FFFFE0DA  ; XREF OUT: 0xFFFFE0DA:loc_FFFFE0DA
  FFFFE0E6  02                rts
loc_FFFFE0E7:
  ; XREF IN: 0xFFFFE121(Code_Near_Call), 0xFFFFE176(Code_Near_Call)
  FFFFE0E7  FB4E88C208        mov.l   #FLASH_FMODR, r4  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE0EC  73452E3D77        add     #773D2Eh, r4, r5
  FFFFE0F1  F85901CC          mov.w   #-33FFh, [r5]
  FFFFE0F5  FB5A8602          mov.l   #286h, r5
loc_FFFFE0F9:
  ; XREF IN: 0xFFFFE0FB(Code_Near_Jump)
  FFFFE0F9  6015              sub     #1, r5
  FFFFE0FB  21FE              bne.b   loc_FFFFE0F9  ; XREF OUT: 0xFFFFE0F9:loc_FFFFE0F9
  FFFFE0FD  73452E3D77        add     #773D2Eh, r4, r5
  FFFFE102  F85900CC          mov.w   #-3400h, [r5]
  FFFFE106  02                rts
loc_FFFFE107:
  ; XREF IN: 0xFFFFE185(Code_Near_Call), 0xFFFFE1C1(Code_Near_Jump), 0xFFFFE27D(Code_Near_Call), 0xFFFFE2DD(Code_Near_Call)
  FFFFE107  7EA6              push.l  r6
  FFFFE109  6603              mov.l   #0, r3
  FFFFE10B  FB6E88C208        mov.l   #FLASH_FMODR, r6  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE110  6101              cmp     #0, r1
  FFFFE112  2016              beq.b   loc_FFFFE128  ; XREF OUT: 0xFFFFE128:loc_FFFFE128
loc_FFFFE114:
  ; XREF IN: 0xFFFFE11F(Code_Near_Jump)
  FFFFE114  7365283D77        add     #773D28h, r6, r5
  FFFFE119  F457              btst    #7, [r5].b
  FFFFE11B  210D              bne.b   loc_FFFFE128  ; XREF OUT: 0xFFFFE128:loc_FFFFE128
  FFFFE11D  6011              sub     #1, r1
  FFFFE11F  21F5              bne.b   loc_FFFFE114  ; XREF OUT: 0xFFFFE114:loc_FFFFE114
  FFFFE121  39C6FF            bsr.w   loc_FFFFE0E7  ; XREF OUT: 0xFFFFE0E7:loc_FFFFE0E7
  FFFFE124  6623              mov.l   #2, r3
  FFFFE126  2E48              bra.b   loc_FFFFE16E  ; XREF OUT: 0xFFFFE16E:loc_FFFFE16E
loc_FFFFE128:
  ; XREF IN: 0xFFFFE112(Code_Near_Jump), 0xFFFFE11B(Code_Near_Jump)
  FFFFE128  FB6E88C208        mov.l   #FLASH_FMODR, r6  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE12D  7365283D77        add     #773D28h, r6, r5
  FFFFE132  F456              btst    #6, [r5].b
  FFFFE134  2113              bne.b   loc_FFFFE147  ; XREF OUT: 0xFFFFE147:loc_FFFFE147
  FFFFE136  7365283D77        add     #773D28h, r6, r5
  FFFFE13B  F455              btst    #5, [r5].b
  FFFFE13D  1A                bne.s   loc_FFFFE147  ; XREF OUT: 0xFFFFE147:loc_FFFFE147
  FFFFE13E  7365283D77        add     #773D28h, r6, r5
  FFFFE143  F454              btst    #4, [r5].b
  FFFFE145  2029              beq.b   loc_FFFFE16E  ; XREF OUT: 0xFFFFE16E:loc_FFFFE16E
loc_FFFFE147:
  ; XREF IN: 0xFFFFE134(Code_Near_Jump), 0xFFFFE13D(Code_Near_Jump)
  FFFFE147  7365283D77        add     #773D28h, r6, r5
  FFFFE14C  F456              btst    #6, [r5].b
  FFFFE14E  2015              beq.b   loc_FFFFE163  ; XREF OUT: 0xFFFFE163:loc_FFFFE163
  FFFFE150  7364880177        add     #770188h, r6, r4
  FFFFE155  5845              movu.b  [r4], r5
  FFFFE157  755510            cmp     #10h, r5
  FFFFE15A  11                beq.s   loc_FFFFE163  ; XREF OUT: 0xFFFFE163:loc_FFFFE163
  FFFFE15B  7365880177        add     #770188h, r6, r5
  FFFFE160  F85410            mov.b   #10h, [r5]
loc_FFFFE163:
  ; XREF IN: 0xFFFFE14E(Code_Near_Jump), 0xFFFFE15A(Code_Near_Jump)
  FFFFE163  FB520000F000      mov.l   #FLASH_PE_CMD_BASE, r5  ; XREF OUT: 0x00F00000:FLASH_PE_CMD_BASE
  FFFFE169  F85450            mov.b   #50h, [r5] ; 'P'
  FFFFE16C  6613              mov.l   #1, r3
loc_FFFFE16E:
  ; XREF IN: 0xFFFFE126(Code_Near_Jump), 0xFFFFE145(Code_Near_Jump)
  FFFFE16E  7365293D77        add     #773D29h, r6, r5
  FFFFE173  F457              btst    #7, [r5].b
  FFFFE175  16                beq.s   loc_FFFFE17B  ; XREF OUT: 0xFFFFE17B:loc_FFFFE17B
  FFFFE176  3971FF            bsr.w   loc_FFFFE0E7  ; XREF OUT: 0xFFFFE0E7:loc_FFFFE0E7
  FFFFE179  6623              mov.l   #2, r3
loc_FFFFE17B:
  ; XREF IN: 0xFFFFE175(Code_Near_Jump)
  FFFFE17B  EF31              mov.l   r3, r1
  FFFFE17D  3F6601            rtsd    #4, r6-r6
loc_FFFFE180:
  ; XREF IN: 0xFFFFE222(Code_Near_Call), 0xFFFFE287(Code_Near_Call), 0xFFFFE2E5(Code_Near_Call)
  FFFFE180  FB1E0F9742        mov.l   #42970Fh, r1
  FFFFE185  3982FF            bsr.w   loc_FFFFE107  ; XREF OUT: 0xFFFFE107:loc_FFFFE107
  FFFFE188  FB3E88C208        mov.l   #FLASH_FMODR, r3  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE18D  73352A3D77        add     #773D2Ah, r3, r5
  FFFFE192  F85900AA          mov.w   #-5600h, [r5]
loc_FFFFE196:
  ; XREF IN: 0xFFFFE19F(Code_Near_Jump)
  FFFFE196  73342A3D77        add     #773D2Ah, r3, r4
  FFFFE19B  5C45              movu.w  [r4], r5
  FFFFE19D  6105              cmp     #0, r5
  FFFFE19F  21F7              bne.b   loc_FFFFE196  ; XREF OUT: 0xFFFFE196:loc_FFFFE196
  FFFFE1A1  3C3102            mov.b   #2, 1[r3]
  FFFFE1A4  02                rts
loc_FFFFE1A5:
  ; XREF IN: 0xFFFFE24D(Code_Near_Call), 0xFFFFE297(Code_Near_Call)
  FFFFE1A5  FB3E88C208        mov.l   #FLASH_FMODR, r3  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE1AA  FB4E2A3D77        mov.l   #773D2Ah, r4
  FFFFE1AF  FF2534            add     r3, r4, r5
  FFFFE1B2  4B34              add     r3, r4
  FFFFE1B4  6601              mov.l   #0, r1
  FFFFE1B6  F85900AA          mov.w   #-5600h, [r5]
  FFFFE1BA  F84901AA          mov.w   #-55FFh, [r4]
  FFFFE1BE  3C3101            mov.b   #1, 1[r3]
  FFFFE1C1  3846FF            bra.w   loc_FFFFE107  ; XREF OUT: 0xFFFFE107:loc_FFFFE107
  FFFFE1C4  6E67              pushm   r6-r7
  FFFFE1C6  FB7E88C208        mov.l   #FLASH_FMODR, r7  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE1CB  73758A0177        add     #77018Ah, r7, r5
  FFFFE1D0  FB4E890177        mov.l   #770189h, r4
  FFFFE1D5  F058              bclr    #0, [r5].b
  FFFFE1D7  FF2574            add     r7, r4, r5
  FFFFE1DA  F05F              bclr    #7, [r5].b
  FFFFE1DC  FF2574            add     r7, r4, r5
  FFFFE1DF  F05C              bclr    #4, [r5].b
  FFFFE1E1  FF2574            add     r7, r4, r5
  FFFFE1E4  F05B              bclr    #3, [r5].b
  FFFFE1E6  FF2574            add     r7, r4, r5
  FFFFE1E9  F059              bclr    #1, [r5].b
  FFFFE1EB  FF2574            add     r7, r4, r5
  FFFFE1EE  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFFFE1F3  F058              bclr    #0, [r5].b
  FFFFE1F5  5A450103          movu.b  301h[r4], r5
  FFFFE1F9  6606              mov.l   #0, r6
  FFFFE1FB  7625F800          and     #0F8h, r5
  FFFFE1FF  CB450103          mov.b   r5, 301h[r4]
  FFFFE203  F24D0202          bclr    #5, 202h[r4].b
  FFFFE207  5A450203          movu.b  302h[r4], r5
  FFFFE20B  7625F800          and     #0F8h, r5
  FFFFE20F  CB450203          mov.b   r5, 302h[r4]
  FFFFE213  F24F0202          bclr    #7, 202h[r4].b
  FFFFE217  73742A3D77        add     #773D2Ah, r7, r4
  FFFFE21C  5C45              movu.w  [r4], r5
  FFFFE21E  6105              cmp     #0, r5
  FFFFE220  200D              beq.b   loc_FFFFE22D  ; XREF OUT: 0xFFFFE22D:loc_FFFFE22D
  FFFFE222  395EFF            bsr.w   loc_FFFFE180  ; XREF OUT: 0xFFFFE180:loc_FFFFE180
  FFFFE225  EF16              mov.l   r1, r6
  FFFFE227  EF65              mov.l   r6, r5
  FFFFE229  6106              cmp     #0, r6
  FFFFE22B  211F              bne.b   loc_FFFFE24A  ; XREF OUT: 0xFFFFE24A:loc_FFFFE24A
loc_FFFFE22D:
  ; XREF IN: 0xFFFFE220(Code_Near_Jump)
  FFFFE22D  7375CC0177        add     #7701CCh, r7, r5
  FFFFE232  FB2200E0FFFE      mov.l   #-1002000h, r2
  FFFFE238  FB1E00807F        mov.l   #7F8000h, r1
  FFFFE23D  FB3A0020          mov.l   #2000h, r3
  FFFFE241  F85901C4          mov.w   #-3BFFh, [r5]
  FFFFE245  3994FE            bsr.w   loc_FFFFE0D9  ; XREF OUT: 0xFFFFE0D9:loc_FFFFE0D9
  FFFFE248  EF65              mov.l   r6, r5
loc_FFFFE24A:
  ; XREF IN: 0xFFFFE22B(Code_Near_Jump)
  FFFFE24A  6105              cmp     #0, r5
  FFFFE24C  18                bne.s   loc_FFFFE254  ; XREF OUT: 0xFFFFE254:loc_FFFFE254
  FFFFE24D  3958FF            bsr.w   loc_FFFFE1A5  ; XREF OUT: 0xFFFFE1A5:loc_FFFFE1A5
  FFFFE250  EF16              mov.l   r1, r6
  FFFFE252  EF15              mov.l   r1, r5
loc_FFFFE254:
  ; XREF IN: 0xFFFFE24C(Code_Near_Jump)
  FFFFE254  6105              cmp     #0, r5
  FFFFE256  212E              bne.b   loc_FFFFE284  ; XREF OUT: 0xFFFFE284:loc_FFFFE284
  FFFFE258  7375603D77        add     #773D60h, r7, r5
  FFFFE25D  F85531            mov.w   #31h, [r5] ; '1'
  FFFFE260  FB420000F000      mov.l   #FLASH_PE_CMD_BASE, r4  ; XREF OUT: 0x00F00000:FLASH_PE_CMD_BASE
  FFFFE266  FB5A0F0F          mov.l   #0F0Fh, r5
  FFFFE26A  FB1A2603          mov.l   #326h, r1
  FFFFE26E  F844E9            mov.b   #-17h, [r4]
  FFFFE271  F84403            mov.b   #3, [r4]
  FFFFE274  D345              mov.w   r5, [r4]
  FFFFE276  D345              mov.w   r5, [r4]
  FFFFE278  D345              mov.w   r5, [r4]
  FFFFE27A  F844D0            mov.b   #-30h, [r4]
  FFFFE27D  398AFE            bsr.w   loc_FFFFE107  ; XREF OUT: 0xFFFFE107:loc_FFFFE107
  FFFFE280  EF15              mov.l   r1, r5
  FFFFE282  EF16              mov.l   r1, r6
loc_FFFFE284:
  ; XREF IN: 0xFFFFE256(Code_Near_Jump)
  FFFFE284  6105              cmp     #0, r5
  FFFFE286  1E                bne.s   loc_FFFFE28C  ; XREF OUT: 0xFFFFE28C:loc_FFFFE28C
  FFFFE287  39F9FE            bsr.w   loc_FFFFE180  ; XREF OUT: 0xFFFFE180:loc_FFFFE180
  FFFFE28A  EF16              mov.l   r1, r6
loc_FFFFE28C:
  ; XREF IN: 0xFFFFE286(Code_Near_Jump)
  FFFFE28C  EF61              mov.l   r6, r1
  FFFFE28E  3F6702            rtsd    #8, r6-r7
loc_FFFFE291:
  ; XREF IN: 0xFFFFE339(Code_Near_Call)
  FFFFE291  7EA6              push.l  r6
  FFFFE293  6040              sub     #4, sp
  FFFFE295  EF16              mov.l   r1, r6
  FFFFE297  390EFF            bsr.w   loc_FFFFE1A5  ; XREF OUT: 0xFFFFE1A5:loc_FFFFE1A5
  FFFFE29A  EF12              mov.l   r1, r2
  FFFFE29C  6101              cmp     #0, r1
  FFFFE29E  212E              bne.b   loc_FFFFE2CC  ; XREF OUT: 0xFFFFE2CC:loc_FFFFE2CC
  FFFFE2A0  FB5E88C208        mov.l   #FLASH_FMODR, r5  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFFFE2A5  3C5101            mov.b   #1, 1[r5]
  FFFFE2A8  73552C3D77        add     #773D2Ch, r5, r5
  FFFFE2AD  F8590155          mov.w   #5501h, [r5]
  FFFFE2B1  FB3280020000      mov.l   #byte_280, r3  ; XREF OUT: 0x00000280:byte_280
  FFFFE2B7  755613            cmp     #13h, r6
  FFFFE2BA  2506              bleu.b  loc_FFFFE2C0  ; XREF OUT: 0xFFFFE2C0:loc_FFFFE2C0
  FFFFE2BC  6612              mov.l   #1, r2
  FFFFE2BE  2E2C              bra.b   loc_FFFFE2EA  ; XREF OUT: 0xFFFFE2EA:loc_FFFFE2EA
loc_FFFFE2C0:
  ; XREF IN: 0xFFFFE2BA(Code_Near_Jump)
  FFFFE2C0  EF64              mov.l   r6, r4
  FFFFE2C2  63C4              mul     #0Ch, r4
  FFFFE2C4  72350005          add     #500h, r3, r5
  FFFFE2C8  4B45              add     r4, r5
  FFFFE2CA  E050              mov.l   [r5], 0[sp]
loc_FFFFE2CC:
  ; XREF IN: 0xFFFFE29E(Code_Near_Jump)
  FFFFE2CC  6101              cmp     #0, r1
  FFFFE2CE  2114              bne.b   loc_FFFFE2E2  ; XREF OUT: 0xFFFFE2E2:loc_FFFFE2E2
  FFFFE2D0  EC05              mov.l   0[sp], r5
  FFFFE2D2  FB1E0F9742        mov.l   #42970Fh, r1
  FFFFE2D7  F85420            mov.b   #20h, [r5] ; ' '
  FFFFE2DA  F854D0            mov.b   #-30h, [r5]
  FFFFE2DD  392AFE            bsr.w   loc_FFFFE107  ; XREF OUT: 0xFFFFE107:loc_FFFFE107
  FFFFE2E0  EF12              mov.l   r1, r2
loc_FFFFE2E2:
  ; XREF IN: 0xFFFFE2CE(Code_Near_Jump)
  FFFFE2E2  6101              cmp     #0, r1
  FFFFE2E4  1E                bne.s   loc_FFFFE2EA  ; XREF OUT: 0xFFFFE2EA:loc_FFFFE2EA
  FFFFE2E5  399BFE            bsr.w   loc_FFFFE180  ; XREF OUT: 0xFFFFE180:loc_FFFFE180
  FFFFE2E8  EF12              mov.l   r1, r2
loc_FFFFE2EA:
  ; XREF IN: 0xFFFFE2BE(Code_Near_Jump), 0xFFFFE2E4(Code_Near_Jump)
  FFFFE2EA  EF21              mov.l   r2, r1
  FFFFE2EC  3F6602            rtsd    #8, r6-r6
loc_FFFFE2EF:
  ; XREF IN: 0xFFFFE0D6(Code_Near_Jump)
  FFFFE2EF  6E6A              pushm   r6-r10
  FFFFE2F1  6040              sub     #4, sp
  FFFFE2F3  6609              mov.l   #0, r9
  FFFFE2F5  754713            mov.l   #13h, r7
  FFFFE2F8  5B1A              movu.b  r1, r10
  FFFFE2FA  754814            mov.l   #14h, r8
  FFFFE2FD  FB6288070000      mov.l   #byte_788, r6  ; XREF OUT: 0x00000788:byte_788
loc_FFFFE303:
  ; XREF IN: 0xFFFFE326(Code_Near_Jump)
  FFFFE303  5B77              movu.b  r7, r7
  FFFFE305  EF75              mov.l   r7, r5
  FFFFE307  63C5              mul     #0Ch, r5
  FFFFE309  4B65              add     r6, r5
  FFFFE30B  06C45A            cmp     [r5].uw, r10
  FFFFE30E  2114              bne.b   loc_FFFFE322  ; XREF OUT: 0xFFFFE322:loc_FFFFE322
  FFFFE310  D307              mov.w   r7, 18h+var_18[sp]
  FFFFE312  3C0264            mov.b   #64h, 18h+var_16[sp] ; 'd'
  FFFFE315  EF01              mov.l   sp, r1
  FFFFE317  391600            bsr.w   sub_FFFFE32D  ; XREF OUT: 0xFFFFE32D:sub_FFFFE32D
  FFFFE31A  B085              movu.b  18h+var_16[sp], r5
  FFFFE31C  6105              cmp     #0, r5
  FFFFE31E  1C                bne.s   loc_FFFFE322  ; XREF OUT: 0xFFFFE322:loc_FFFFE322
  FFFFE31F  6619              mov.l   #1, r9
  FFFFE321  0F                bra.s   loc_FFFFE328  ; XREF OUT: 0xFFFFE328:loc_FFFFE328
loc_FFFFE322:
  ; XREF IN: 0xFFFFE30E(Code_Near_Jump), 0xFFFFE31E(Code_Near_Jump)
  FFFFE322  6017              sub     #1, r7
  FFFFE324  6018              sub     #1, r8
  FFFFE326  21DD              bne.b   loc_FFFFE303  ; XREF OUT: 0xFFFFE303:loc_FFFFE303
loc_FFFFE328:
  ; XREF IN: 0xFFFFE321(Code_Near_Jump)
  FFFFE328  EF91              mov.l   r9, r1
  FFFFE32A  3F6A06            rtsd    #18h, r6-r10
