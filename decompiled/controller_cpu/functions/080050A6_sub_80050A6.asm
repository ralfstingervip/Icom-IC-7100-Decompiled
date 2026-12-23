; ============================================================================
; Function: sub_80050A6
; Address:  0x080050A6 - 0x08005416 (size=880 bytes, chunks=1)
; Callers (3):
;   <- 0x08005032 (sub_8004FE4) [Code_Near_Call]
;   <- 0x0800509E (sub_8004FE4) [Code_Near_Call]
;   <- 0x0803A6E8 (sub_803A65E) [Code_Near_Call]
; Callees (7):
;   -> 0x080048B4 (sub_80048B4) [Code_Near_Call]
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x0802EBA0 (sub_802EBA0) [Code_Near_Call]
;   -> 0x080055A4 (sub_80055A4) [Code_Near_Call]
;   -> 0x080048F2 (sub_80048F2) [Code_Near_Call]
;   -> 0x080045D4 (sub_80045D4) [Code_Near_Call]
;   -> 0x08030664 (sub_8030664) [Code_Near_Call]
; ============================================================================

sub_80050A6:
  ; XREF IN: 0x08005032(Code_Near_Call), 0x0800509E(Code_Near_Call), 0x0803A6E8(Code_Near_Call)
  080050A6  2DE9F84F          PUSH.W  {R3-R11,LR}
  080050AA  8AB0              SUB     SP, SP, #0x28
  080050AC  0746              MOV     R7, R0
  080050AE  0C46              MOV     R4, R1
  080050B0  1546              MOV     R5, R2
  080050B2  159E              LDR     R6, [SP,#0x50+arg_4]
  080050B4  0020              MOVS    R0, #0
  080050B6  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  080050BA  0A98              LDR     R0, [SP,#0x50+var_28]
  080050BC  0078              LDRB    R0, [R0]
  080050BE  0890              STR     R0, [SP,#0x50+var_30]
  080050C0  0020              MOVS    R0, #0
  080050C2  0990              STR     R0, [SP,#0x50+var_2C]
  080050C4  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  080050C8  8046              MOV     R8, R0
  080050CA  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  080050CE  0120              MOVS    R0, #1
  080050D0  0790              STR     R0, [SP,#0x50+var_34]
  080050D2  DFF8C404          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08005598:off_8005598, 0x20001044:unk_20001044
  080050D6  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  080050D8  0006              LSLS    R0, R0, #0x18
  080050DA  07D4              BMI     loc_80050EC  ; XREF OUT: 0x080050EC:loc_80050EC
  080050DC  DFF8BC94          LDR.W   R9, =unk_20001D90  ; XREF OUT: 0x0800559C:off_800559C, 0x20001D90:unk_20001D90
  080050E0  4946              MOV     R1, R9
  080050E2  2046              MOV     R0, R4
  080050E4  FFF7E6FB          BL      sub_80048B4  ; XREF OUT: 0x080048B4:sub_80048B4
  080050E8  0546              MOV     R5, R0
  080050EA  4C46              MOV     R4, R9
loc_80050EC:
  ; XREF IN: 0x080050DA(Code_Near_Jump)
  080050EC  062F              CMP     R7, #6
  080050EE  00F0DD80          BEQ.W   loc_80052AC  ; XREF OUT: 0x080052AC:loc_80052AC
  080050F2  AE42              CMP     R6, R5
  080050F4  80F08C81          BCS.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  080050F8  072F              CMP     R7, #7
  080050FA  1CBF              ITT NE
  080050FC  082F              CMPNE   R7, #8
  080050FE  092F              CMPNE   R7, #9
  08005100  2DD1              BNE     loc_800515E  ; XREF OUT: 0x0800515E:loc_800515E
  08005102  A146              MOV     R9, R4
  08005104  C246              MOV     R10, R8
  08005106  0120              MOVS    R0, #1
  08005108  0990              STR     R0, [SP,#0x50+var_2C]
  0800510A  072F              CMP     R7, #7
  0800510C  06D0              BEQ     loc_800511C  ; XREF OUT: 0x0800511C:loc_800511C
  0800510E  0220              MOVS    R0, #2
  08005110  0790              STR     R0, [SP,#0x50+var_34]
  08005112  082F              CMP     R7, #8
  08005114  08BF              IT EQ
  08005116  0120              MOVEQ   R0, #1
  08005118  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
loc_800511C:
  ; XREF IN: 0x0800510C(Code_Near_Jump)
  0800511C  FEB1              CBZ     R6, loc_800515E  ; XREF OUT: 0x0800515E:loc_800515E
  0800511E  B346              MOV     R11, R6
  08005120  02E0              B       loc_8005128  ; XREF OUT: 0x08005128:loc_8005128
loc_8005122:
  ; XREF IN: 0x08005146(Code_Near_Jump)
  08005122  BAF1000F          CMP.W   R10, #0
  08005126  08D1              BNE     loc_800513A  ; XREF OUT: 0x0800513A:loc_800513A
loc_8005128:
  ; XREF IN: 0x08005120(Code_Near_Jump)
  08005128  4846              MOV     R0, R9
  0800512A  2BF091FA          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  0800512E  5FEA0008          MOVS.W  R8, R0
  08005132  04D0              BEQ     loc_800513E  ; XREF OUT: 0x0800513E:loc_800513E
  08005134  4FF0010A          MOV.W   R10, #1
  08005138  01E0              B       loc_800513E  ; XREF OUT: 0x0800513E:loc_800513E
loc_800513A:
  ; XREF IN: 0x08005126(Code_Near_Jump)
  0800513A  4FF0000A          MOV.W   R10, #0
loc_800513E:
  ; XREF IN: 0x08005132(Code_Near_Jump), 0x08005138(Code_Near_Jump)
  0800513E  09F10109          ADD.W   R9, R9, #1
  08005142  BBF1010B          SUBS.W  R11, R11, #1
  08005146  ECD1              BNE     loc_8005122  ; XREF OUT: 0x08005122:loc_8005122
  08005148  BAF1000F          CMP.W   R10, #0
  0800514C  07D0              BEQ     loc_800515E  ; XREF OUT: 0x0800515E:loc_800515E
  0800514E  3019              ADDS    R0, R6, R4
  08005150  441E              SUBS    R4, R0, #1
  08005152  A81B              SUBS    R0, R5, R6
  08005154  451C              ADDS    R5, R0, #1
  08005156  0120              MOVS    R0, #1
  08005158  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  0800515C  04E0              B       loc_8005168  ; XREF OUT: 0x08005168:loc_8005168
loc_800515E:
  ; XREF IN: 0x08005100(Code_Near_Jump), 0x0800511C(Code_Near_Jump), 0x0800514C(Code_Near_Jump)
  0800515E  3419              ADDS    R4, R6, R4
  08005160  AD1B              SUBS    R5, R5, R6
  08005162  01E0              B       loc_8005168  ; XREF OUT: 0x08005168:loc_8005168
loc_8005164:
  ; XREF IN: 0x080052A2(Code_Near_Jump)
  08005164  A41C              ADDS    R4, R4, #2
  08005166  AD1E              SUBS    R5, R5, #2
loc_8005168:
  ; XREF IN: 0x0800515C(Code_Near_Jump), 0x08005162(Code_Near_Jump), 0x080052AA(Code_Near_Jump)
  08005168  EDB2              UXTB    R5, R5
  0800516A  002D              CMP     R5, #0
  0800516C  00F05081          BEQ.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  08005170  0020              MOVS    R0, #0
  08005172  8DF81300          STRB.W  R0, [SP,#0x50+var_3D]
  08005176  0026              MOVS    R6, #0
  08005178  8146              MOV     R9, R0
  0800517A  0998              LDR     R0, [SP,#0x50+var_2C]
  0800517C  68B1              CBZ     R0, loc_800519A  ; XREF OUT: 0x0800519A:loc_800519A
  0800517E  2046              MOV     R0, R4
  08005180  2BF066FA          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08005184  5FEA0008          MOVS.W  R8, R0
  08005188  0CBF              ITE EQ
  0800518A  0A27              MOVEQ   R7, #0xA
  0800518C  0B27              MOVNE   R7, #0xB
  0800518E  9DF81000          LDRB.W  R0, [SP,#0x50+var_40]
  08005192  0799              LDR     R1, [SP,#0x50+var_34]
  08005194  4843              MULS    R0, R1
  08005196  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
loc_800519A:
  ; XREF IN: 0x0800517C(Code_Near_Jump)
  0800519A  B8F1000F          CMP.W   R8, #0
  0800519E  0DD1              BNE     loc_80051BC  ; XREF OUT: 0x080051BC:loc_80051BC
  080051A0  2178              LDRB    R1, [R4]
  080051A2  3846              MOV     R0, R7
  080051A4  29F0FCFC          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  080051A8  8346              MOV     R11, R0
  080051AA  04AB              ADD     R3, SP, #0x50+var_40
  080051AC  5A46              MOV     R2, R11
  080051AE  3946              MOV     R1, R7
  080051B0  05A8              ADD     R0, SP, #0x50+var_3C
  080051B2  00F0F7F9          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  080051B6  BBF1FF0F          CMP.W   R11, #0xFF
  080051BA  10E0              B       loc_80051DE  ; XREF OUT: 0x080051DE:loc_80051DE
loc_80051BC:
  ; XREF IN: 0x0800519E(Code_Near_Jump)
  080051BC  4FF6FF7A          MOVW    R10, #0xFFFF
  080051C0  022D              CMP     R5, #2
  080051C2  04D3              BCC     loc_80051CE  ; XREF OUT: 0x080051CE:loc_80051CE
  080051C4  2046              MOV     R0, R4
  080051C6  FFF794FB          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  080051CA  8346              MOV     R11, R0
  080051CC  00E0              B       loc_80051D0  ; XREF OUT: 0x080051D0:loc_80051D0
loc_80051CE:
  ; XREF IN: 0x080051C2(Code_Near_Jump)
  080051CE  D346              MOV     R11, R10
loc_80051D0:
  ; XREF IN: 0x080051CC(Code_Near_Jump)
  080051D0  04AB              ADD     R3, SP, #0x50+var_40
  080051D2  5A46              MOV     R2, R11
  080051D4  3946              MOV     R1, R7
  080051D6  05A8              ADD     R0, SP, #0x50+var_3C
  080051D8  00F0E4F9          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  080051DC  D345              CMP     R11, R10
loc_80051DE:
  ; XREF IN: 0x080051BA(Code_Near_Jump)
  080051DE  1EBF              ITTT NE
  080051E0  0698              LDRNE   R0, [SP,#0x50+var_38]
  080051E2  0028              CMPNE   R0, #0
  080051E4  4FF00109          MOVNE.W R9, #1
  080051E8  9DF81400          LDRB.W  R0, [SP,#0x50+var_3C]
  080051EC  0799              LDR     R1, [SP,#0x50+var_34]
  080051EE  4843              MULS    R0, R1
  080051F0  5FFA80FA          UXTB.W  R10, R0
  080051F4  9DF81100          LDRB.W  R0, [SP,#0x50+var_3F]
  080051F8  40B1              CBZ     R0, loc_800520C  ; XREF OUT: 0x0800520C:loc_800520C
  080051FA  9DF81400          LDRB.W  R0, [SP,#0x50+var_3C]
  080051FE  4008              LSRS    R0, R0, #1
  08005200  8DF81300          STRB.W  R0, [SP,#0x50+var_3D]
  08005204  4FEA5A0A          MOV.W   R10, R10,LSR#1
  08005208  8DF81160          STRB.W  R6, [SP,#0x50+var_3F]
loc_800520C:
  ; XREF IN: 0x080051F8(Code_Near_Jump)
  0800520C  0898              LDR     R0, [SP,#0x50+var_30]
  0800520E  9DF85C10          LDRB.W  R1, [SP,#0x50+arg_C]
  08005212  01EB000B          ADD.W   R11, R1, R0
  08005216  0A98              LDR     R0, [SP,#0x50+var_28]
  08005218  0178              LDRB    R1, [R0]
  0800521A  0AEB0100          ADD.W   R0, R10, R1
  0800521E  8345              CMP     R11, R0
  08005220  0EDA              BGE     loc_8005240  ; XREF OUT: 0x08005240:loc_8005240
  08005222  9DF85800          LDRB.W  R0, [SP,#0x50+arg_8]
  08005226  0028              CMP     R0, #0
  08005228  00F0F280          BEQ.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  0800522C  0898              LDR     R0, [SP,#0x50+var_30]
  0800522E  401A              SUBS    R0, R0, R1
  08005230  9DF85C20          LDRB.W  R2, [SP,#0x50+arg_C]
  08005234  1018              ADDS    R0, R2, R0
  08005236  5FFA80FA          UXTB.W  R10, R0
  0800523A  079A              LDR     R2, [SP,#0x50+var_34]
  0800523C  9AFBF2F6          SDIV.W  R6, R10, R2
loc_8005240:
  ; XREF IN: 0x08005220(Code_Near_Jump)
  08005240  B9F1000F          CMP.W   R9, #0
  08005244  1FBF              ITTTT NE
  08005246  0020              MOVNE   R0, #0
  08005248  9DF95020          LDRSBNE.W R2, [SP,#0x50+arg_0]
  0800524C  069B              LDRNE   R3, [SP,#0x50+var_38]
  0800524E  002B              CMPNE   R3, #0
  08005250  13D0              BEQ     loc_800527A  ; XREF OUT: 0x0800527A:loc_800527A
  08005252  002A              CMP     R2, #0
  08005254  44BF              ITT MI
  08005256  5042              NEGMI   R0, R2
  08005258  0022              MOVMI   R2, #0
  0800525A  9DF86030          LDRB.W  R3, [SP,#0x50+arg_10]
  0800525E  0393              STR     R3, [SP,#0x50+var_44]
  08005260  9DF81230          LDRB.W  R3, [SP,#0x50+var_3E]
  08005264  0293              STR     R3, [SP,#0x50+var_48]
  08005266  C0B2              UXTB    R0, R0
  08005268  0190              STR     R0, [SP,#0x50+var_4C]
  0800526A  F6B2              UXTB    R6, R6
  0800526C  0096              STR     R6, [SP,#0x50+var_50]
  0800526E  9DF81330          LDRB.W  R3, [SP,#0x50+var_3D]
  08005272  D2B2              UXTB    R2, R2
  08005274  05A8              ADD     R0, SP, #0x50+var_3C
  08005276  FFF7ADF9          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_800527A:
  ; XREF IN: 0x08005250(Code_Near_Jump)
  0800527A  0A98              LDR     R0, [SP,#0x50+var_28]
  0800527C  0078              LDRB    R0, [R0]
  0800527E  9DF81010          LDRB.W  R1, [SP,#0x50+var_40]
  08005282  5144              ADD     R1, R10
  08005284  0818              ADDS    R0, R1, R0
  08005286  0A99              LDR     R1, [SP,#0x50+var_28]
  08005288  0870              STRB    R0, [R1]
  0800528A  0A98              LDR     R0, [SP,#0x50+var_28]
  0800528C  0078              LDRB    R0, [R0]
  0800528E  5845              CMP     R0, R11
  08005290  80F2BE80          BGE.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  08005294  C828              CMP     R0, #0xC8
  08005296  80F0BB80          BCS.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  0800529A  B8F1000F          CMP.W   R8, #0
  0800529E  02D0              BEQ     loc_80052A6  ; XREF OUT: 0x080052A6:loc_80052A6
  080052A0  022D              CMP     R5, #2
  080052A2  BFF45FAF          BCS.W   loc_8005164  ; XREF OUT: 0x08005164:loc_8005164
loc_80052A6:
  ; XREF IN: 0x0800529E(Code_Near_Jump)
  080052A6  641C              ADDS    R4, R4, #1
  080052A8  6D1E              SUBS    R5, R5, #1
  080052AA  5DE7              B       loc_8005168  ; XREF OUT: 0x08005168:loc_8005168
loc_80052AC:
  ; XREF IN: 0x080050EE(Code_Near_Jump)
  080052AC  AE42              CMP     R6, R5
  080052AE  80F0AF80          BCS.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  080052B2  A046              MOV     R8, R4
  080052B4  0027              MOVS    R7, #0
  080052B6  C6B1              CBZ     R6, loc_80052EA  ; XREF OUT: 0x080052EA:loc_80052EA
  080052B8  B146              MOV     R9, R6
  080052BA  00E0              B       loc_80052BE  ; XREF OUT: 0x080052BE:loc_80052BE
loc_80052BC:
  ; XREF IN: 0x080052D6(Code_Near_Jump)
  080052BC  37B9              CBNZ    R7, loc_80052CC  ; XREF OUT: 0x080052CC:loc_80052CC
loc_80052BE:
  ; XREF IN: 0x080052BA(Code_Near_Jump)
  080052BE  4046              MOV     R0, R8
  080052C0  2BF0D0F9          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  080052C4  0128              CMP     R0, #1
  080052C6  02D1              BNE     loc_80052CE  ; XREF OUT: 0x080052CE:loc_80052CE
  080052C8  0127              MOVS    R7, #1
  080052CA  00E0              B       loc_80052CE  ; XREF OUT: 0x080052CE:loc_80052CE
loc_80052CC:
  ; XREF IN: 0x080052BC(Code_Near_Jump)
  080052CC  0027              MOVS    R7, #0
loc_80052CE:
  ; XREF IN: 0x080052C6(Code_Near_Jump), 0x080052CA(Code_Near_Jump)
  080052CE  08F10108          ADD.W   R8, R8, #1
  080052D2  B9F10109          SUBS.W  R9, R9, #1
  080052D6  F1D1              BNE     loc_80052BC  ; XREF OUT: 0x080052BC:loc_80052BC
  080052D8  3FB1              CBZ     R7, loc_80052EA  ; XREF OUT: 0x080052EA:loc_80052EA
  080052DA  3019              ADDS    R0, R6, R4
  080052DC  441E              SUBS    R4, R0, #1
  080052DE  A81B              SUBS    R0, R5, R6
  080052E0  451C              ADDS    R5, R0, #1
  080052E2  0120              MOVS    R0, #1
  080052E4  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  080052E8  04E0              B       loc_80052F4  ; XREF OUT: 0x080052F4:loc_80052F4
loc_80052EA:
  ; XREF IN: 0x080052B6(Code_Near_Jump), 0x080052D8(Code_Near_Jump)
  080052EA  3419              ADDS    R4, R6, R4
  080052EC  AD1B              SUBS    R5, R5, R6
  080052EE  01E0              B       loc_80052F4  ; XREF OUT: 0x080052F4:loc_80052F4
loc_80052F0:
  ; XREF IN: 0x08005406(Code_Near_Jump)
  080052F0  A41C              ADDS    R4, R4, #2
  080052F2  AD1E              SUBS    R5, R5, #2
loc_80052F4:
  ; XREF IN: 0x080052E8(Code_Near_Jump), 0x080052EE(Code_Near_Jump), 0x0800540E(Code_Near_Jump)
  080052F4  EDB2              UXTB    R5, R5
  080052F6  002D              CMP     R5, #0
  080052F8  00F08A80          BEQ.W   loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  080052FC  0020              MOVS    R0, #0
  080052FE  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  08005302  0026              MOVS    R6, #0
  08005304  8146              MOV     R9, R0
  08005306  2046              MOV     R0, R4
  08005308  2BF0ACF9          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  0800530C  8046              MOV     R8, R0
  0800530E  B8F1020F          CMP.W   R8, #2
  08005312  08BF              IT EQ
  08005314  0A27              MOVEQ   R7, #0xA
  08005316  10D0              BEQ     loc_800533A  ; XREF OUT: 0x0800533A:loc_800533A
  08005318  B8F1010F          CMP.W   R8, #1
  0800531C  09D1              BNE     loc_8005332  ; XREF OUT: 0x08005332:loc_8005332
  0800531E  0B27              MOVS    R7, #0xB
loc_8005320:
  ; XREF IN: 0x08005338(Code_Near_Jump)
  08005320  4FF6FF7A          MOVW    R10, #0xFFFF
  08005324  022D              CMP     R5, #2
  08005326  16D3              BCC     loc_8005356  ; XREF OUT: 0x08005356:loc_8005356
  08005328  2046              MOV     R0, R4
  0800532A  FFF7E2FA          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  0800532E  8346              MOV     R11, R0
  08005330  12E0              B       loc_8005358  ; XREF OUT: 0x08005358:loc_8005358
loc_8005332:
  ; XREF IN: 0x0800531C(Code_Near_Jump)
  08005332  0327              MOVS    R7, #3
  08005334  B8F1000F          CMP.W   R8, #0
  08005338  F2D1              BNE     loc_8005320  ; XREF OUT: 0x08005320:loc_8005320
loc_800533A:
  ; XREF IN: 0x08005316(Code_Near_Jump)
  0800533A  2178              LDRB    R1, [R4]
  0800533C  3846              MOV     R0, R7
  0800533E  29F02FFC          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  08005342  8346              MOV     R11, R0
  08005344  04AB              ADD     R3, SP, #0x50+var_40
  08005346  5A46              MOV     R2, R11
  08005348  3946              MOV     R1, R7
  0800534A  05A8              ADD     R0, SP, #0x50+var_3C
  0800534C  00F02AF9          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08005350  BBF1FF0F          CMP.W   R11, #0xFF
  08005354  07E0              B       loc_8005366  ; XREF OUT: 0x08005366:loc_8005366
loc_8005356:
  ; XREF IN: 0x08005326(Code_Near_Jump)
  08005356  D346              MOV     R11, R10
loc_8005358:
  ; XREF IN: 0x08005330(Code_Near_Jump)
  08005358  04AB              ADD     R3, SP, #0x50+var_40
  0800535A  5A46              MOV     R2, R11
  0800535C  3946              MOV     R1, R7
  0800535E  05A8              ADD     R0, SP, #0x50+var_3C
  08005360  00F020F9          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08005364  D345              CMP     R11, R10
loc_8005366:
  ; XREF IN: 0x08005354(Code_Near_Jump)
  08005366  1EBF              ITTT NE
  08005368  0698              LDRNE   R0, [SP,#0x50+var_38]
  0800536A  0028              CMPNE   R0, #0
  0800536C  4FF00109          MOVNE.W R9, #1
  08005370  9DF81470          LDRB.W  R7, [SP,#0x50+var_3C]
  08005374  9DF81100          LDRB.W  R0, [SP,#0x50+var_3F]
  08005378  20B1              CBZ     R0, loc_8005384  ; XREF OUT: 0x08005384:loc_8005384
  0800537A  7F08              LSRS    R7, R7, #1
  0800537C  8DF81270          STRB.W  R7, [SP,#0x50+var_3E]
  08005380  8DF81160          STRB.W  R6, [SP,#0x50+var_3F]
loc_8005384:
  ; XREF IN: 0x08005378(Code_Near_Jump)
  08005384  0898              LDR     R0, [SP,#0x50+var_30]
  08005386  9DF85C10          LDRB.W  R1, [SP,#0x50+arg_C]
  0800538A  01EB000B          ADD.W   R11, R1, R0
  0800538E  0A98              LDR     R0, [SP,#0x50+var_28]
  08005390  0178              LDRB    R1, [R0]
  08005392  7818              ADDS    R0, R7, R1
  08005394  8345              CMP     R11, R0
  08005396  09DA              BGE     loc_80053AC  ; XREF OUT: 0x080053AC:loc_80053AC
  08005398  9DF85800          LDRB.W  R0, [SP,#0x50+arg_8]
  0800539C  C0B3              CBZ     R0, loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  0800539E  0898              LDR     R0, [SP,#0x50+var_30]
  080053A0  401A              SUBS    R0, R0, R1
  080053A2  9DF85C20          LDRB.W  R2, [SP,#0x50+arg_C]
  080053A6  1018              ADDS    R0, R2, R0
  080053A8  C7B2              UXTB    R7, R0
  080053AA  3E46              MOV     R6, R7
loc_80053AC:
  ; XREF IN: 0x08005396(Code_Near_Jump)
  080053AC  B9F1000F          CMP.W   R9, #0
  080053B0  1FBF              ITTTT NE
  080053B2  0020              MOVNE   R0, #0
  080053B4  9DF95020          LDRSBNE.W R2, [SP,#0x50+arg_0]
  080053B8  069B              LDRNE   R3, [SP,#0x50+var_38]
  080053BA  002B              CMPNE   R3, #0
  080053BC  11D0              BEQ     loc_80053E2  ; XREF OUT: 0x080053E2:loc_80053E2
  080053BE  002A              CMP     R2, #0
  080053C0  44BF              ITT MI
  080053C2  5042              NEGMI   R0, R2
  080053C4  0022              MOVMI   R2, #0
  080053C6  9DF86030          LDRB.W  R3, [SP,#0x50+arg_10]
  080053CA  0393              STR     R3, [SP,#0x50+var_44]
  080053CC  0023              MOVS    R3, #0
  080053CE  0293              STR     R3, [SP,#0x50+var_48]
  080053D0  C0B2              UXTB    R0, R0
  080053D2  0190              STR     R0, [SP,#0x50+var_4C]
  080053D4  0096              STR     R6, [SP,#0x50+var_50]
  080053D6  9DF81230          LDRB.W  R3, [SP,#0x50+var_3E]
  080053DA  D2B2              UXTB    R2, R2
  080053DC  05A8              ADD     R0, SP, #0x50+var_3C
  080053DE  FFF7F9F8          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_80053E2:
  ; XREF IN: 0x080053BC(Code_Near_Jump)
  080053E2  0A98              LDR     R0, [SP,#0x50+var_28]
  080053E4  0078              LDRB    R0, [R0]
  080053E6  9DF81010          LDRB.W  R1, [SP,#0x50+var_40]
  080053EA  C919              ADDS    R1, R1, R7
  080053EC  0818              ADDS    R0, R1, R0
  080053EE  0A99              LDR     R1, [SP,#0x50+var_28]
  080053F0  0870              STRB    R0, [R1]
  080053F2  0A98              LDR     R0, [SP,#0x50+var_28]
  080053F4  0078              LDRB    R0, [R0]
  080053F6  5845              CMP     R0, R11
  080053F8  0ADA              BGE     loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  080053FA  C828              CMP     R0, #0xC8
  080053FC  08D2              BCS     loc_8005410  ; XREF OUT: 0x08005410:loc_8005410
  080053FE  B8F1010F          CMP.W   R8, #1
  08005402  02D1              BNE     loc_800540A  ; XREF OUT: 0x0800540A:loc_800540A
  08005404  022D              CMP     R5, #2
  08005406  BFF473AF          BCS.W   loc_80052F0  ; XREF OUT: 0x080052F0:loc_80052F0
loc_800540A:
  ; XREF IN: 0x08005402(Code_Near_Jump)
  0800540A  641C              ADDS    R4, R4, #1
  0800540C  6D1E              SUBS    R5, R5, #1
  0800540E  71E7              B       loc_80052F4  ; XREF OUT: 0x080052F4:loc_80052F4
loc_8005410:
  ; XREF IN: 0x080050F4(Code_Near_Jump), 0x0800516C(Code_Near_Jump), 0x08005228(Code_Near_Jump), 0x08005290(Code_Near_Jump), 0x08005296(Code_Near_Jump), 0x080052AE(Code_Near_Jump), 0x080052F8(Code_Near_Jump), 0x0800539C(Code_Near_Jump), ... (+2)
  08005410  0BB0              ADD     SP, SP, #0x2C ; ','
  08005412  BDE8F08F          POP.W   {R4-R11,PC}
