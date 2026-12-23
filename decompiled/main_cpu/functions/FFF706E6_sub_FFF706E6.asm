; ============================================================================
; Function: sub_FFF706E6
; Address:  0xFFF706E6 - 0xFFF70822 (size=316 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71462 (sub_FFF71441) [Code_Near_Call]
;   <- 0xFFF71577 (sub_FFF71556) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF7095B (sub_FFF7095B) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF706E6:
  ; XREF IN: 0xFFF71462(Code_Near_Call), 0xFFF71577(Code_Near_Call)
  FFF706E6  6E6C              pushm   r6-r12
  FFF706E8  6040              sub     #4, sp
  FFF706EA  FB4E000008        mov.l   #SYSTEM_BASE, r4  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF706EF  A94D              mov.l   14h[r4], r5
  FFF706F1  FB9E007008        mov.l   #ICU_IR_BASE, r9  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF706F6  7B75              bclr    #17h, r5
  FFF706F8  FBA2B02B0100      mov.l   #byte_12BB0, r10  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF706FE  EF1B              mov.l   r1, r11
  FFF70700  A14D              mov.l   r5, 14h[r4]
  FFF70702  FA94801287        mov.b   #-79h, 1280h[r9]
  FFF70707  F8A401            mov.b   #1, [r10]
  FFF7070A  FB6E408208        mov.l   #SCI0_BASE, r6  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF7070F  3C62A0            mov.b   #-60h, 2[r6]
  FFF70712  F56504            btst    #5, 4[r6].b
  FFF70715  11                beq.s   loc_FFF7071E  ; XREF OUT: 0xFFF7071E:loc_FFF7071E
  FFF70716  F16D04            bclr    #5, 4[r6].b
loc_FFF70719:
  ; XREF IN: 0xFFF7071C(Code_Near_Jump)
  FFF70719  F56504            btst    #5, 4[r6].b
  FFF7071C  21FD              bne.b   loc_FFF70719  ; XREF OUT: 0xFFF70719:loc_FFF70719
loc_FFF7071E:
  ; XREF IN: 0xFFF70715(Code_Near_Jump)
  FFF7071E  F56404            btst    #4, 4[r6].b
  FFF70721  11                beq.s   loc_FFF7072A  ; XREF OUT: 0xFFF7072A:loc_FFF7072A
  FFF70722  F16C04            bclr    #4, 4[r6].b
loc_FFF70725:
  ; XREF IN: 0xFFF70728(Code_Near_Jump)
  FFF70725  F56404            btst    #4, 4[r6].b
  FFF70728  21FD              bne.b   loc_FFF70725  ; XREF OUT: 0xFFF70725:loc_FFF70725
loc_FFF7072A:
  ; XREF IN: 0xFFF70721(Code_Near_Jump)
  FFF7072A  F56304            btst    #3, 4[r6].b
  FFF7072D  11                beq.s   loc_FFF70736  ; XREF OUT: 0xFFF70736:loc_FFF70736
  FFF7072E  F16B04            bclr    #3, 4[r6].b
loc_FFF70731:
  ; XREF IN: 0xFFF70734(Code_Near_Jump)
  FFF70731  F56304            btst    #3, 4[r6].b
  FFF70734  21FD              bne.b   loc_FFF70731  ; XREF OUT: 0xFFF70731:loc_FFF70731
loc_FFF70736:
  ; XREF IN: 0xFFF7072D(Code_Near_Jump)
  FFF70736  FB7E50C300        mov.l   #byte_C350, r7  ; XREF OUT: 0x0000C350:byte_C350
  FFF7073B  FB8A0002          mov.l   #200h, r8
loc_FFF7073F:
  ; XREF IN: 0xFFF70783(Code_Near_Jump)
  FFF7073F  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF70744  C8B48112          mov.b   [r11], 1281h[r4]
  FFF70748  2E1C              bra.b   loc_FFF70764  ; XREF OUT: 0xFFF70764:loc_FFF70764
loc_FFF7074A:
  ; XREF IN: 0xFFF7076A(Code_Near_Jump)
  FFF7074A  6017              sub     #1, r7
  FFF7074C  5F77              movu.w  r7, r7
  FFF7074E  6107              cmp     #0, r7
  FFF70750  210E              bne.b   loc_FFF7075E  ; XREF OUT: 0xFFF7075E:loc_FFF7075E
  FFF70752  3C6200            mov.b   #0, 2[r6]
  FFF70755  FB12000063C0      mov.l   #-3F9D0000h, r1
  FFF7075B  38BA00            bra.w   loc_FFF70815  ; XREF OUT: 0xFFF70815:loc_FFF70815
loc_FFF7075E:
  ; XREF IN: 0xFFF70750(Code_Near_Jump)
  FFF7075E  6631              mov.l   #3, r1
  FFF70760  0512FCFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
loc_FFF70764:
  ; XREF IN: 0xFFF70748(Code_Near_Jump)
  FFF70764  F590D8            btst    #0, 0D8h[r9].b
  FFF70767  FCDB52            scgeu.l r5
  FFF7076A  20E0              beq.b   loc_FFF7074A  ; XREF OUT: 0xFFF7074A:loc_FFF7074A
  FFF7076C  FD38B5            movu.b  [r11+], r5
  FFF7076F  FBC28ED2F9FF      mov.l   #unk_FFF9D28E, r12  ; XREF OUT: 0xFFF9D28E:unk_FFF9D28E
  FFF70775  FEC5C5            movu.b  [r5, r12], r5
  FFF70778  F198D8            bclr    #0, 0D8h[r9].b
  FFF7077B  80ED              mov.b   r5, 3[r6]
  FFF7077D  6018              sub     #1, r8
  FFF7077F  5F88              movu.w  r8, r8
  FFF70781  6108              cmp     #0, r8
  FFF70783  21BC              bne.b   loc_FFF7073F  ; XREF OUT: 0xFFF7073F:loc_FFF7073F
  FFF70785  39D601            bsr.w   sub_FFF7095B  ; XREF OUT: 0xFFF7095B:sub_FFF7095B
  FFF70788  D301              mov.w   r1, 4+var_4[sp]
  FFF7078A  2E1B              bra.b   loc_FFF707A5  ; XREF OUT: 0xFFF707A5:loc_FFF707A5
loc_FFF7078C:
  ; XREF IN: 0xFFF707AB(Code_Near_Jump)
  FFF7078C  6017              sub     #1, r7
  FFF7078E  5F77              movu.w  r7, r7
  FFF70790  6107              cmp     #0, r7
  FFF70792  210D              bne.b   loc_FFF7079F  ; XREF OUT: 0xFFF7079F:loc_FFF7079F
  FFF70794  3C6200            mov.b   #0, 2[r6]
  FFF70797  FB12002163C0      mov.l   #-3F9CDF00h, r1
  FFF7079D  2E78              bra.b   loc_FFF70815  ; XREF OUT: 0xFFF70815:loc_FFF70815
loc_FFF7079F:
  ; XREF IN: 0xFFF70792(Code_Near_Jump)
  FFF7079F  6631              mov.l   #3, r1
  FFF707A1  05D1FBFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
loc_FFF707A5:
  ; XREF IN: 0xFFF7078A(Code_Near_Jump)
  FFF707A5  F590D8            btst    #0, 0D8h[r9].b
  FFF707A8  FCDB52            scgeu.l r5
  FFF707AB  20E1              beq.b   loc_FFF7078C  ; XREF OUT: 0xFFF7078C:loc_FFF7078C
  FFF707AD  B00C              movu.b  4+var_3[sp], r4
  FFF707AF  FEC4C5            movu.b  [r4, r12], r5
  FFF707B2  800D              mov.b   r5, 4+var_3[sp]
  FFF707B4  F198D8            bclr    #0, 0D8h[r9].b
  FFF707B7  C5060103          mov.b   4+var_3[sp], 3[r6]
  FFF707BB  2E1B              bra.b   loc_FFF707D6  ; XREF OUT: 0xFFF707D6:loc_FFF707D6
loc_FFF707BD:
  ; XREF IN: 0xFFF707DC(Code_Near_Jump)
  FFF707BD  6017              sub     #1, r7
  FFF707BF  5F77              movu.w  r7, r7
  FFF707C1  6107              cmp     #0, r7
  FFF707C3  210D              bne.b   loc_FFF707D0  ; XREF OUT: 0xFFF707D0:loc_FFF707D0
  FFF707C5  3C6200            mov.b   #0, 2[r6]
  FFF707C8  FB12003463C0      mov.l   #-3F9CCC00h, r1
  FFF707CE  2E47              bra.b   loc_FFF70815  ; XREF OUT: 0xFFF70815:loc_FFF70815
loc_FFF707D0:
  ; XREF IN: 0xFFF707C3(Code_Near_Jump)
  FFF707D0  6631              mov.l   #3, r1
  FFF707D2  05A0FBFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
loc_FFF707D6:
  ; XREF IN: 0xFFF707BB(Code_Near_Jump)
  FFF707D6  F590D8            btst    #0, 0D8h[r9].b
  FFF707D9  FCDB52            scgeu.l r5
  FFF707DC  20E1              beq.b   loc_FFF707BD  ; XREF OUT: 0xFFF707BD:loc_FFF707BD
  FFF707DE  5805              movu.b  4+var_4[sp], r5
  FFF707E0  FEC5C4            movu.b  [r5, r12], r4
  FFF707E3  C304              mov.b   r4, 4+var_4[sp]
  FFF707E5  F198D8            bclr    #0, 0D8h[r9].b
  FFF707E8  C40603            mov.b   4+var_4[sp], 3[r6]
  FFF707EB  2E1B              bra.b   loc_FFF70806  ; XREF OUT: 0xFFF70806:loc_FFF70806
loc_FFF707ED:
  ; XREF IN: 0xFFF70809(Code_Near_Jump)
  FFF707ED  6017              sub     #1, r7
  FFF707EF  5F77              movu.w  r7, r7
  FFF707F1  6107              cmp     #0, r7
  FFF707F3  210D              bne.b   loc_FFF70800  ; XREF OUT: 0xFFF70800:loc_FFF70800
  FFF707F5  3C6200            mov.b   #0, 2[r6]
  FFF707F8  FB12004763C0      mov.l   #-3F9CB900h, r1
  FFF707FE  2E17              bra.b   loc_FFF70815  ; XREF OUT: 0xFFF70815:loc_FFF70815
loc_FFF70800:
  ; XREF IN: 0xFFF707F3(Code_Near_Jump)
  FFF70800  6631              mov.l   #3, r1
  FFF70802  0570FBFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
loc_FFF70806:
  ; XREF IN: 0xFFF707EB(Code_Near_Jump)
  FFF70806  F56204            btst    #2, 4[r6].b
  FFF70809  20E4              beq.b   loc_FFF707ED  ; XREF OUT: 0xFFF707ED:loc_FFF707ED
  FFF7080B  6601              mov.l   #0, r1
  FFF7080D  3C6200            mov.b   #0, 2[r6]
  FFF70810  C3A1              mov.b   r1, [r10]
  FFF70812  3F6C08            rtsd    #20h, r6-r12 ; ' '
loc_FFF70815:
  ; XREF IN: 0xFFF7075B(Code_Near_Jump), 0xFFF7079D(Code_Near_Jump), 0xFFF707CE(Code_Near_Jump), 0xFFF707FE(Code_Near_Jump)
  FFF70815  0530FAFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70819  F8A400            mov.b   #0, [r10]
  FFF7081C  FB16FE            mov.l   #-2, r1
  FFF7081F  3F6C08            rtsd    #20h, r6-r12
