; ============================================================================
; Function: sub_FFF1CF3E
; Address:  0xFFF1CF3E - 0xFFF1D34C (size=1038 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1B765 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1D451 (sub_FFF1D432) [Code_Near_Jump]
;   <- 0xFFF24455 (sub_FFF243AA) [Code_Near_Jump]
;   <- 0xFFF244C5 (sub_FFF244AA) [Code_Near_Call]
;   <- 0xFFF2455D (sub_FFF24545) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF1CD23 (sub_FFF1CD23) [Code_Near_Call]
;   -> 0xFFF1D47D (sub_FFF1D47D) [Code_Near_Call]
;   -> 0xFFF36573 (sub_FFF36573) [Code_Near_Call]
;   -> 0xFFF39438 (sub_FFF39438) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
;   -> 0xFFF1C961 (sub_FFF1C961) [Code_Near_Call]
;   -> 0xFFF06C47 (sub_FFF06C47) [Code_Near_Call]
;   -> 0xFFF3FDAC (sub_FFF3FDAC) [Code_Near_Call]
;   -> 0xFFF06F87 (sub_FFF06F87) [Code_Near_Call]
;   -> 0xFFF0C01C (sub_FFF0C01C) [Code_Near_Call]
;   -> 0xFFF06E2F (sub_FFF06E2F) [Code_Near_Call]
; ============================================================================

sub_FFF1CF3E:
  ; XREF IN: 0xFFF1D451(Code_Near_Jump), 0xFFF24455(Code_Near_Jump), 0xFFF244C5(Code_Near_Call), 0xFFF2455D(Code_Near_Call)
  FFF1CF3E  5B11              movu.b  r1, r1
  FFF1CF40  39E3FD            bsr.w   sub_FFF1CD23  ; XREF OUT: 0xFFF1CD23:sub_FFF1CD23
loc_FFF1CF43:
  ; XREF IN: 0xFFF1B765(Code_Near_Call)
  FFF1CF43  7EA6              push.l  r6
  FFF1CF45  FB2212D60000      mov.l   #byte_D612, r2  ; XREF OUT: 0x0000D612:byte_D612
  FFF1CF4B  5825              movu.b  [r2], r5
  FFF1CF4D  6105              cmp     #0, r5
  FFF1CF4F  19                bne.s   loc_FFF1CF58  ; XREF OUT: 0xFFF1CF58:loc_FFF1CF58
  FFF1CF50  FB5210D60000      mov.l   #byte_D610, r5  ; XREF OUT: 0x0000D610:byte_D610
  FFF1CF56  F05F              bclr    #7, [r5].b
loc_FFF1CF58:
  ; XREF IN: 0xFFF1CF4F(Code_Near_Jump)
  FFF1CF58  7FB8              clrpsw  i
loc_FFF1CF5A:
  ; XREF IN: 0xFFF1CF5F(Code_Near_Jump)
  FFF1CF5A  FD6A05            mvfc    psw, r5
  FFF1CF5D  7D05              btst    #10h, r5
  FFF1CF5F  21FB              bne.b   loc_FFF1CF5A  ; XREF OUT: 0xFFF1CF5A:loc_FFF1CF5A
  FFF1CF61  391C05            bsr.w   sub_FFF1D47D  ; XREF OUT: 0xFFF1D47D:sub_FFF1D47D
  FFF1CF64  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF1CF6A  F15801            bclr    #0, 1[r5].b
  FFF1CF6D  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF1CF73  B951              movu.w  8[r5], r1
  FFF1CF75  FB3294070000      mov.l   #byte_794, r3  ; XREF OUT: 0x00000794:byte_794
  FFF1CF7B  06C53104          cmp     8[r3].uw, r1
  FFF1CF7F  15                beq.s   loc_FFF1CF84  ; XREF OUT: 0xFFF1CF84:loc_FFF1CF84
  FFF1CF80  05F39501          bsr.a   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
loc_FFF1CF84:
  ; XREF IN: 0xFFF1CF7F(Code_Near_Jump)
  FFF1CF84  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1CF89  6603              mov.l   #0, r3
  FFF1CF8B  CB53C410          mov.b   r3, 10C4h[r5]
  FFF1CF8F  F25F1A02          bclr    #7, 21Ah[r5].b
  FFF1CF93  F25E1A02          bclr    #6, 21Ah[r5].b
  FFF1CF97  F2581B02          bclr    #0, 21Bh[r5].b
  FFF1CF9B  F2591B02          bclr    #1, 21Bh[r5].b
  FFF1CF9F  CB534212          mov.b   r3, 1242h[r5]
  FFF1CFA3  CB534012          mov.b   r3, 1240h[r5]
  FFF1CFA7  F158D7            bclr    #0, 0D7h[r5].b
  FFF1CFAA  F158D6            bclr    #0, 0D6h[r5].b
  FFF1CFAD  F158D8            bclr    #0, 0D8h[r5].b
  FFF1CFB0  F158D9            bclr    #0, 0D9h[r5].b
  FFF1CFB3  F25B1B02          bclr    #3, 21Bh[r5].b
  FFF1CFB7  F25A1B02          bclr    #2, 21Bh[r5].b
  FFF1CFBB  F25C1B02          bclr    #4, 21Bh[r5].b
  FFF1CFBF  F25D1B02          bclr    #5, 21Bh[r5].b
  FFF1CFC3  CB534A12          mov.b   r3, 124Ah[r5]
  FFF1CFC7  F158DB            bclr    #0, 0DBh[r5].b
  FFF1CFCA  F158DA            bclr    #0, 0DAh[r5].b
  FFF1CFCD  F158DC            bclr    #0, 0DCh[r5].b
  FFF1CFD0  F158DD            bclr    #0, 0DDh[r5].b
  FFF1CFD3  F25F1B02          bclr    #7, 21Bh[r5].b
  FFF1CFD7  F25E1B02          bclr    #6, 21Bh[r5].b
  FFF1CFDB  F2581C02          bclr    #0, 21Ch[r5].b
  FFF1CFDF  F2591C02          bclr    #1, 21Ch[r5].b
  FFF1CFE3  CB535212          mov.b   r3, 1252h[r5]
  FFF1CFE7  F158DF            bclr    #0, 0DFh[r5].b
  FFF1CFEA  F158DE            bclr    #0, 0DEh[r5].b
  FFF1CFED  F158E0            bclr    #0, 0E0h[r5].b
  FFF1CFF0  F158E1            bclr    #0, 0E1h[r5].b
  FFF1CFF3  F25B1D02          bclr    #3, 21Dh[r5].b
  FFF1CFF7  F25A1D02          bclr    #2, 21Dh[r5].b
  FFF1CFFB  F25C1D02          bclr    #4, 21Dh[r5].b
  FFF1CFFF  F25D1D02          bclr    #5, 21Dh[r5].b
  FFF1D003  CB536A12          mov.b   r3, 126Ah[r5]
  FFF1D007  F158EB            bclr    #0, 0EBh[r5].b
  FFF1D00A  F158EA            bclr    #0, 0EAh[r5].b
  FFF1D00D  F158EC            bclr    #0, 0ECh[r5].b
  FFF1D010  F158ED            bclr    #0, 0EDh[r5].b
  FFF1D013  F25F1D02          bclr    #7, 21Dh[r5].b
  FFF1D017  F25E1D02          bclr    #6, 21Dh[r5].b
  FFF1D01B  F2581E02          bclr    #0, 21Eh[r5].b
  FFF1D01F  F2591E02          bclr    #1, 21Eh[r5].b
  FFF1D023  CB537212          mov.b   r3, 1272h[r5]
  FFF1D027  F158EF            bclr    #0, 0EFh[r5].b
  FFF1D02A  F158EE            bclr    #0, 0EEh[r5].b
  FFF1D02D  FB4E008308        mov.l   #byte_88300, r4  ; XREF OUT: 0x00088300:byte_88300
  FFF1D032  F158F0            bclr    #0, 0F0h[r5].b
  FFF1D035  F158F1            bclr    #0, 0F1h[r5].b
  FFF1D038  F04F              bclr    #7, [r4].b
  FFF1D03A  FB4E208308        mov.l   #byte_88320, r4  ; XREF OUT: 0x00088320:byte_88320
  FFF1D03F  F04F              bclr    #7, [r4].b
  FFF1D041  CB530011          mov.b   r3, 1100h[r5]
  FFF1D045  CB537011          mov.b   r3, 1170h[r5]
  FFF1D049  CB531411          mov.b   r3, 1114h[r5]
  FFF1D04D  CB532411          mov.b   r3, 1124h[r5]
  FFF1D051  CB533411          mov.b   r3, 1134h[r5]
  FFF1D055  CB534411          mov.b   r3, 1144h[r5]
  FFF1D059  CB535411          mov.b   r3, 1154h[r5]
  FFF1D05D  CB536411          mov.b   r3, 1164h[r5]
  FFF1D061  CB538411          mov.b   r3, 1184h[r5]
  FFF1D065  CB539411          mov.b   r3, 1194h[r5]
  FFF1D069  CB53A411          mov.b   r3, 11A4h[r5]
  FFF1D06D  CB53B411          mov.b   r3, 11B4h[r5]
  FFF1D071  CB53C411          mov.b   r3, 11C4h[r5]
  FFF1D075  CB53D411          mov.b   r3, 11D4h[r5]
  FFF1D079  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF1D07E  F15D10            bclr    #5, 10h[r5].b
  FFF1D081  FB5E608008        mov.l   #byte_88060, r5  ; XREF OUT: 0x00088060:byte_88060
  FFF1D086  F15D10            bclr    #5, 10h[r5].b
  FFF1D089  FB5E808008        mov.l   #byte_88080, r5  ; XREF OUT: 0x00088080:byte_88080
  FFF1D08E  F15D10            bclr    #5, 10h[r5].b
  FFF1D091  FB5EA08008        mov.l   #byte_880A0, r5  ; XREF OUT: 0x000880A0:byte_880A0
  FFF1D096  F15D10            bclr    #5, 10h[r5].b
  FFF1D099  059FC301          bsr.a   sub_FFF39438  ; XREF OUT: 0xFFF39438:sub_FFF39438
  FFF1D09D  66A6              mov.l   #0Ah, r6
loc_FFF1D09F:
  ; XREF IN: 0xFFF1D0A8(Code_Near_Jump)
  FFF1D09F  7541C8            mov.l   #-38h, r1
  FFF1D0A2  050054FE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1D0A6  6016              sub     #1, r6
  FFF1D0A8  21F7              bne.b   loc_FFF1D09F  ; XREF OUT: 0xFFF1D09F:loc_FFF1D09F
  FFF1D0AA  FB2212D60000      mov.l   #byte_D612, r2  ; XREF OUT: 0x0000D612:byte_D612
  FFF1D0B0  5821              movu.b  [r2], r1
  FFF1D0B2  39AFF8            bsr.w   sub_FFF1C961  ; XREF OUT: 0xFFF1C961:sub_FFF1C961
  FFF1D0B5  7EB6              pop     r6
  FFF1D0B7  7100F0            add     #-10h, sp, sp
  FFF1D0BA  F80E01C008        mov.l   #byte_8C001, 10h+var_10[sp]  ; XREF OUT: 0x0008C001:byte_8C001
  FFF1D0BF  F90E0100C108      mov.l   #byte_8C100, 10h+var_C[sp]  ; XREF OUT: 0x0008C100:byte_8C100
  FFF1D0C5  F90E02007008      mov.l   #ICU_IR_BASE, 10h+var_8[sp]  ; XREF OUT: 0x00087000:ICU_IR_BASE
loc_FFF1D0CB:
  ; XREF IN: 0xFFF1D33A(Code_Near_Jump)
  FFF1D0CB  FBE2F8AA0000      mov.l   #byte_AAF8, r14  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF1D0D1  FB5E000008        mov.l   #SYSTEM_BASE, r5  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF1D0D6  F8E402            mov.b   #2, [r14]
  FFF1D0D9  F9590600CF        mov.w   #-3100h, 0Ch[r5]
loc_FFF1D0DE:
  ; XREF IN: 0xFFF1D0F8(Code_Near_Jump)
  FFF1D0DE  FB4E1C8900        mov.l   #byte_891C, r4  ; XREF OUT: 0x0000891C:byte_891C
  FFF1D0E3  A08C              mov.l   r4, 10h+var_4[sp]
loc_FFF1D0E5:
  ; XREF IN: 0xFFF1D0F4(Code_Near_Jump)
  FFF1D0E5  EC02              mov.l   10h+var_10[sp], r2
  FFF1D0E7  F52040            btst    #0, 40h[r2].b
  FFF1D0EA  FCDB52            scgeu.l r5
  FFF1D0ED  11                beq.s   loc_FFF1D0F6  ; XREF OUT: 0xFFF1D0F6:loc_FFF1D0F6
  FFF1D0EE  6014              sub     #1, r4
  FFF1D0F0  A08C              mov.l   r4, 10h+var_4[sp]
  FFF1D0F2  6104              cmp     #0, r4
  FFF1D0F4  21F1              bne.b   loc_FFF1D0E5  ; XREF OUT: 0xFFF1D0E5:loc_FFF1D0E5
loc_FFF1D0F6:
  ; XREF IN: 0xFFF1D0ED(Code_Near_Jump)
  FFF1D0F6  6104              cmp     #0, r4
  FFF1D0F8  21E6              bne.b   loc_FFF1D0DE  ; XREF OUT: 0xFFF1D0DE:loc_FFF1D0DE
  FFF1D0FA  FBE2FAAA0000      mov.l   #byte_AAFA, r14  ; XREF OUT: 0x0000AAFA:byte_AAFA
  FFF1D100  F8E401            mov.b   #1, [r14]
  FFF1D103  FBE2B3C20000      mov.l   #byte_C2B3, r14  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1D109  59E169            movu.b  69h[r14], r1
  FFF1D10C  053B9BFE          bsr.a   sub_FFF06C47  ; XREF OUT: 0xFFF06C47:sub_FFF06C47
  FFF1D110  ED0F01            mov.l   10h+var_C[sp], r15
  FFF1D113  A883              mov.l   10h+var_8[sp], r3
  FFF1D115  F1F009            bset    #0, 9[r15].b
  FFF1D118  F2380802          bclr    #0, 208h[r3].b
  FFF1D11C  F2380053          bclr    #0, 5300h[r3].b
  FFF1D120  5E35A029          movu.w  5340h[r3], r5
  FFF1D124  EC02              mov.l   10h+var_10[sp], r2
  FFF1D126  7805              bset    #0, r5
  FFF1D128  DB35A029          mov.w   r5, 5340h[r3]
  FFF1D12C  5A342003          movu.b  320h[r3], r4
  FFF1D130  7624F800          and     #0F8h, r4
  FFF1D134  6534              or      #3, r4
  FFF1D136  CB342003          mov.b   r4, 320h[r3]
  FFF1D13A  5A352053          movu.b  5320h[r3], r5
  FFF1D13E  7625F300          and     #0F3h, r5
  FFF1D142  CB352053          mov.b   r5, 5320h[r3]
  FFF1D146  F12060            bset    #0, 60h[r2].b
loc_FFF1D149:
  ; XREF IN: 0xFFF1D14F(Code_Near_Jump)
  FFF1D149  F52060            btst    #0, 60h[r2].b
  FFF1D14C  FCDB52            scgeu.l r5
  FFF1D14F  20FA              beq.b   loc_FFF1D149  ; XREF OUT: 0xFFF1D149:loc_FFF1D149
  FFF1D151  03                nop
  FFF1D152  03                nop
  FFF1D153  03                nop
  FFF1D154  03                nop
  FFF1D155  F13840            bclr    #0, 40h[r3].b
  FFF1D158  F2300053          bset    #0, 5300h[r3].b
  FFF1D15C  F2300802          bset    #0, 208h[r3].b
  FFF1D160  F1F109            bset    #1, 9[r15].b
  FFF1D163  F2390802          bclr    #1, 208h[r3].b
  FFF1D167  F2380153          bclr    #0, 5301h[r3].b
  FFF1D16B  5E35A029          movu.w  5340h[r3], r5
  FFF1D16F  7815              bset    #1, r5
  FFF1D171  DB35A029          mov.w   r5, 5340h[r3]
  FFF1D175  5A352103          movu.b  321h[r3], r5
  FFF1D179  7625F800          and     #0F8h, r5
  FFF1D17D  6535              or      #3, r5
  FFF1D17F  CB352103          mov.b   r5, 321h[r3]
  FFF1D183  5A352153          movu.b  5321h[r3], r5
  FFF1D187  65C5              or      #0Ch, r5
  FFF1D189  CB352153          mov.b   r5, 5321h[r3]
  FFF1D18D  F12160            bset    #1, 60h[r2].b
loc_FFF1D190:
  ; XREF IN: 0xFFF1D196(Code_Near_Jump)
  FFF1D190  F52160            btst    #1, 60h[r2].b
  FFF1D193  FCDB52            scgeu.l r5
  FFF1D196  20FA              beq.b   loc_FFF1D190  ; XREF OUT: 0xFFF1D190:loc_FFF1D190
  FFF1D198  03                nop
  FFF1D199  03                nop
  FFF1D19A  03                nop
  FFF1D19B  03                nop
  FFF1D19C  F13841            bclr    #0, 41h[r3].b
  FFF1D19F  F2300153          bset    #0, 5301h[r3].b
  FFF1D1A3  F2310802          bset    #1, 208h[r3].b
  FFF1D1A7  F1F209            bset    #2, 9[r15].b
  FFF1D1AA  F23A0802          bclr    #2, 208h[r3].b
  FFF1D1AE  F2380253          bclr    #0, 5302h[r3].b
  FFF1D1B2  5E35A029          movu.w  5340h[r3], r5
  FFF1D1B6  7825              bset    #2, r5
  FFF1D1B8  DB35A029          mov.w   r5, 5340h[r3]
  FFF1D1BC  5A352203          movu.b  322h[r3], r5
  FFF1D1C0  7625F800          and     #0F8h, r5
  FFF1D1C4  6535              or      #3, r5
  FFF1D1C6  CB352203          mov.b   r5, 322h[r3]
  FFF1D1CA  5A352253          movu.b  5322h[r3], r5
  FFF1D1CE  7625F300          and     #0F3h, r5
  FFF1D1D2  7825              bset    #2, r5
  FFF1D1D4  CB352253          mov.b   r5, 5322h[r3]
  FFF1D1D8  F12260            bset    #2, 60h[r2].b
loc_FFF1D1DB:
  ; XREF IN: 0xFFF1D1E1(Code_Near_Jump)
  FFF1D1DB  F52260            btst    #2, 60h[r2].b
  FFF1D1DE  FCDB52            scgeu.l r5
  FFF1D1E1  20FA              beq.b   loc_FFF1D1DB  ; XREF OUT: 0xFFF1D1DB:loc_FFF1D1DB
  FFF1D1E3  03                nop
  FFF1D1E4  03                nop
  FFF1D1E5  03                nop
  FFF1D1E6  03                nop
  FFF1D1E7  F13842            bclr    #0, 42h[r3].b
  FFF1D1EA  F2300253          bset    #0, 5302h[r3].b
  FFF1D1EE  F2320802          bset    #2, 208h[r3].b
  FFF1D1F2  F23F1B02          bclr    #7, 21Bh[r3].b
  FFF1D1F6  F23E1B02          bclr    #6, 21Bh[r3].b
  FFF1D1FA  F2381C02          bclr    #0, 21Ch[r3].b
  FFF1D1FE  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D203  F2391C02          bclr    #1, 21Ch[r3].b
  FFF1D207  FA54521200        mov.b   #0, 1252h[r5]
  FFF1D20C  F138DF            bclr    #0, 0DFh[r3].b
  FFF1D20F  F138DE            bclr    #0, 0DEh[r3].b
  FFF1D212  F138E0            bclr    #0, 0E0h[r3].b
  FFF1D215  F138E1            bclr    #0, 0E1h[r3].b
  FFF1D218  FBE212D60000      mov.l   #byte_D612, r14  ; XREF OUT: 0x0000D612:byte_D612
  FFF1D21E  58E5              movu.b  [r14], r5
  FFF1D220  6105              cmp     #0, r5
  FFF1D222  207E              beq.b   loc_FFF1D2A0  ; XREF OUT: 0xFFF1D2A0:loc_FFF1D2A0
  FFF1D224  F23C0802          bclr    #4, 208h[r3].b
  FFF1D228  F2380453          bclr    #0, 5304h[r3].b
  FFF1D22C  5E35A029          movu.w  5340h[r3], r5
  FFF1D230  7845              bset    #4, r5
  FFF1D232  DB35A029          mov.w   r5, 5340h[r3]
  FFF1D236  5A342403          movu.b  324h[r3], r4
  FFF1D23A  7624F800          and     #0F8h, r4
  FFF1D23E  6534              or      #3, r4
  FFF1D240  CB342403          mov.b   r4, 324h[r3]
  FFF1D244  5A352453          movu.b  5324h[r3], r5
  FFF1D248  FB4E03C008        mov.l   #byte_8C003, r4  ; XREF OUT: 0x0008C003:byte_8C003
  FFF1D24D  7625F300          and     #0F3h, r5
  FFF1D251  7835              bset    #3, r5
  FFF1D253  CB352453          mov.b   r5, 5324h[r3]
  FFF1D257  F14460            bset    #4, 60h[r4].b
loc_FFF1D25A:
  ; XREF IN: 0xFFF1D260(Code_Near_Jump)
  FFF1D25A  F54460            btst    #4, 60h[r4].b
  FFF1D25D  FCDB52            scgeu.l r5
  FFF1D260  20FA              beq.b   loc_FFF1D25A  ; XREF OUT: 0xFFF1D25A:loc_FFF1D25A
  FFF1D262  03                nop
  FFF1D263  03                nop
  FFF1D264  03                nop
  FFF1D265  03                nop
  FFF1D266  F13844            bclr    #0, 44h[r3].b
  FFF1D269  F2300453          bset    #0, 5304h[r3].b
  FFF1D26D  F2340802          bset    #4, 208h[r3].b
  FFF1D271  F54440            btst    #4, 40h[r4].b
  FFF1D274  202C              beq.b   loc_FFF1D2A0  ; XREF OUT: 0xFFF1D2A0:loc_FFF1D2A0
  FFF1D276  FB5E88C208        mov.l   #FLASH_FMODR, r5  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFF1D27B  3C5102            mov.b   #2, 1[r5]
  FFF1D27E  7FB8              clrpsw  i
loc_FFF1D280:
  ; XREF IN: 0xFFF1D285(Code_Near_Jump)
  FFF1D280  FD6A05            mvfc    psw, r5
  FFF1D283  7D05              btst    #10h, r5
  FFF1D285  21FB              bne.b   loc_FFF1D280  ; XREF OUT: 0xFFF1D280:loc_FFF1D280
  FFF1D287  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D28C  FA591408FFA5      mov.w   #-5A01h, 1028h[r5]
  FFF1D292  FA591408FE5A      mov.w   #5AFEh, 1028h[r5]
  FFF1D298  FA5915085F5A      mov.w   #5A5Fh, 102Ah[r5]
loc_FFF1D29E:
  ; XREF IN: 0xFFF1D29E(Code_Near_Jump)
  FFF1D29E  2E00              bra.b   loc_FFF1D29E  ; XREF OUT: 0xFFF1D29E:loc_FFF1D29E
loc_FFF1D2A0:
  ; XREF IN: 0xFFF1D222(Code_Near_Jump), 0xFFF1D274(Code_Near_Jump)
  FFF1D2A0  7F96              wait
  FFF1D2A2  FBE2F8AA0000      mov.l   #byte_AAF8, r14  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF1D2A8  58E4              movu.b  [r14], r4
  FFF1D2AA  6134              cmp     #3, r4
  FFF1D2AC  210F              bne.b   loc_FFF1D2BB  ; XREF OUT: 0xFFF1D2BB:loc_FFF1D2BB
  FFF1D2AE  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF1D2B4  3C5A00            mov.b   #0, 0Ah[r5]
  FFF1D2B7  05F52A02          bsr.a   sub_FFF3FDAC  ; XREF OUT: 0xFFF3FDAC:sub_FFF3FDAC
loc_FFF1D2BB:
  ; XREF IN: 0xFFF1D2AC(Code_Near_Jump), 0xFFF1D317(Code_Near_Jump)
  FFF1D2BB  FBE2F8AA0000      mov.l   #byte_AAF8, r14  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF1D2C1  58E5              movu.b  [r14], r5
  FFF1D2C3  6135              cmp     #3, r5
  FFF1D2C5  2154              bne.b   loc_FFF1D319  ; XREF OUT: 0xFFF1D319:loc_FFF1D319
  FFF1D2C7  05C09CFE          bsr.a   sub_FFF06F87  ; XREF OUT: 0xFFF06F87:sub_FFF06F87
  FFF1D2CB  0551EDFE          bsr.a   sub_FFF0C01C  ; XREF OUT: 0xFFF0C01C:sub_FFF0C01C
  FFF1D2CF  6101              cmp     #0, r1
  FFF1D2D1  213C              bne.b   loc_FFF1D30D  ; XREF OUT: 0xFFF1D30D:loc_FFF1D30D
  FFF1D2D3  FBE2398A0000      mov.l   #byte_8A39, r14  ; XREF OUT: 0x00008A39:byte_8A39
  FFF1D2D9  58E5              movu.b  [r14], r5
  FFF1D2DB  6105              cmp     #0, r5
  FFF1D2DD  2010              beq.b   loc_FFF1D2ED  ; XREF OUT: 0xFFF1D2ED:loc_FFF1D2ED
  FFF1D2DF  6605              mov.l   #0, r5
  FFF1D2E1  C3E5              mov.b   r5, [r14]
  FFF1D2E3  FBE2FAAA0000      mov.l   #byte_AAFA, r14  ; XREF OUT: 0x0000AAFA:byte_AAFA
  FFF1D2E9  C3E5              mov.b   r5, [r14]
  FFF1D2EB  2E2E              bra.b   loc_FFF1D319  ; XREF OUT: 0xFFF1D319:loc_FFF1D319
loc_FFF1D2ED:
  ; XREF IN: 0xFFF1D2DD(Code_Near_Jump)
  FFF1D2ED  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF1D2F3  B2C5              movu.b  0Ah[r4], r5
  FFF1D2F5  7555C8            cmp     #-38h, r5
  FFF1D2F8  2B15              ble.b   loc_FFF1D30D  ; XREF OUT: 0xFFF1D30D:loc_FFF1D30D
  FFF1D2FA  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF1D2FF  F059              bclr    #1, [r5].b
  FFF1D301  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D306  FA54241100        mov.b   #0, 1124h[r5]
  FFF1D30B  2E0E              bra.b   loc_FFF1D319  ; XREF OUT: 0xFFF1D319:loc_FFF1D319
loc_FFF1D30D:
  ; XREF IN: 0xFFF1D2D1(Code_Near_Jump), 0xFFF1D2F8(Code_Near_Jump)
  FFF1D30D  FBE2FAAA0000      mov.l   #byte_AAFA, r14  ; XREF OUT: 0x0000AAFA:byte_AAFA
  FFF1D313  58E5              movu.b  [r14], r5
  FFF1D315  6105              cmp     #0, r5
  FFF1D317  21A4              bne.b   loc_FFF1D2BB  ; XREF OUT: 0xFFF1D2BB:loc_FFF1D2BB
loc_FFF1D319:
  ; XREF IN: 0xFFF1D2C5(Code_Near_Jump), 0xFFF1D2EB(Code_Near_Jump), 0xFFF1D30B(Code_Near_Jump)
  FFF1D319  A883              mov.l   10h+var_8[sp], r3
  FFF1D31B  F2380053          bclr    #0, 5300h[r3].b
  FFF1D31F  F2380153          bclr    #0, 5301h[r3].b
  FFF1D323  F2380453          bclr    #0, 5304h[r3].b
  FFF1D327  7FB8              clrpsw  i
loc_FFF1D329:
  ; XREF IN: 0xFFF1D32E(Code_Near_Jump)
  FFF1D329  FD6A05            mvfc    psw, r5
  FFF1D32C  7D05              btst    #10h, r5
  FFF1D32E  21FB              bne.b   loc_FFF1D329  ; XREF OUT: 0xFFF1D329:loc_FFF1D329
  FFF1D330  FBE2FAAA0000      mov.l   #byte_AAFA, r14  ; XREF OUT: 0x0000AAFA:byte_AAFA
  FFF1D336  58E5              movu.b  [r14], r5
  FFF1D338  6105              cmp     #0, r5
  FFF1D33A  3B91FD            bne.w   loc_FFF1D0CB  ; XREF OUT: 0xFFF1D0CB:loc_FFF1D0CB
  FFF1D33D  05F29AFE          bsr.a   sub_FFF06E2F  ; XREF OUT: 0xFFF06E2F:sub_FFF06E2F
  FFF1D341  FB42B9D50000      mov.l   #byte_D5B9, r4  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1D347  F84401            mov.b   #1, [r4]
  FFF1D34A  6704              rtsd    #4
