; ============================================================================
; Function: sub_80045D4
; Address:  0x080045D4 - 0x080048B4 (size=736 bytes, chunks=1)
; Callers (10):
;   <- 0x08004C92 (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004D54 (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004E7C (sub_8004D84) [Code_Near_Call]
;   <- 0x08004F3E (sub_8004D84) [Code_Near_Call]
;   <- 0x08004FC8 (sub_8004F70) [Code_Near_Call]
;   <- 0x08005276 (sub_80050A6) [Code_Near_Call]
;   <- 0x080053DE (sub_80050A6) [Code_Near_Call]
;   <- 0x0802F4D0 (sub_802F47E) [Code_Near_Call]
;   <- 0x0802F50A (sub_802F47E) [Code_Near_Call]
;   <- 0x0802F55C (sub_802F47E) [Code_Near_Call]
; ============================================================================

sub_80045D4:
  ; XREF IN: 0x08004C92(Code_Near_Call), 0x08004D54(Code_Near_Call), 0x08004E7C(Code_Near_Call), 0x08004F3E(Code_Near_Call), 0x08004FC8(Code_Near_Call), 0x08005276(Code_Near_Call), 0x080053DE(Code_Near_Call), 0x0802F4D0(Code_Near_Call), ... (+2)
  080045D4  2DE9F14F          PUSH.W  {R0,R4-R11,LR}
  080045D8  90B0              SUB     SP, SP, #0x40
  080045DA  1846              MOV     R0, R3
  080045DC  109B              LDR     R3, [SP,#0x68+var_28]
  080045DE  5B68              LDR     R3, [R3,#4]
  080045E0  002B              CMP     R3, #0
  080045E2  00F06481          BEQ.W   loc_80048AE  ; XREF OUT: 0x080048AE:loc_80048AE
  080045E6  02F00703          AND.W   R3, R2, #7
  080045EA  0593              STR     R3, [SP,#0x68+var_54]
  080045EC  D208              LSRS    R2, R2, #3
  080045EE  109B              LDR     R3, [SP,#0x68+var_28]
  080045F0  1B78              LDRB    R3, [R3]
  080045F2  9842              CMP     R0, R3
  080045F4  28BF              IT CS
  080045F6  0020              MOVCS   R0, #0
  080045F8  9DF86840          LDRB.W  R4, [SP,#0x68+arg_0]
  080045FC  9C42              CMP     R4, R3
  080045FE  24BF              ITT CS
  08004600  0024              MOVCS   R4, #0
  08004602  8DF86840          STRBCS.W R4, [SP,#0x68+arg_0]
  08004606  9DF86C40          LDRB.W  R4, [SP,#0x68+arg_4]
  0800460A  102C              CMP     R4, #0x10
  0800460C  24BF              ITT CS
  0800460E  0F24              MOVCS   R4, #0xF
  08004610  8DF86C40          STRBCS.W R4, [SP,#0x68+arg_4]
  08004614  9DF86840          LDRB.W  R4, [SP,#0x68+arg_0]
  08004618  14B9              CBNZ    R4, loc_8004620  ; XREF OUT: 0x08004620:loc_8004620
  0800461A  FF24              MOVS    R4, #0xFF
  0800461C  8DF86840          STRB.W  R4, [SP,#0x68+arg_0]
loc_8004620:
  ; XREF IN: 0x08004618(Code_Near_Jump)
  08004620  1B1A              SUBS    R3, R3, R0
  08004622  DBB2              UXTB    R3, R3
  08004624  0793              STR     R3, [SP,#0x68+var_4C]
  08004626  0023              MOVS    R3, #0
  08004628  0490              STR     R0, [SP,#0x68+var_58]
  0800462A  0598              LDR     R0, [SP,#0x68+var_54]
  0800462C  C0F10800          RSB.W   R0, R0, #8
  08004630  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  08004634  9DF86C00          LDRB.W  R0, [SP,#0x68+arg_4]
  08004638  C0F10800          RSB.W   R0, R0, #8
  0800463C  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  08004640  0CAC              ADD     R4, SP, #0x68+var_38
  08004642  08AD              ADD     R5, SP, #0x68+var_48
  08004644  11E0              B       loc_800466A  ; XREF OUT: 0x0800466A:loc_800466A
loc_8004646:
  ; XREF IN: 0x080048AC(Code_Near_Jump)
  08004646  89F80000          STRB.W  R0, [R9]
loc_800464A:
  ; XREF IN: 0x08004826(Code_Near_Jump), 0x0800485A(Code_Near_Jump), 0x08004884(Code_Near_Jump), 0x0800488E(Code_Near_Jump)
  0800464A  7F1C              ADDS    R7, R7, #1
  0800464C  FFB2              UXTB    R7, R7
  0800464E  0AF2C80A          ADDW    R10, R10, #0xC8
  08004652  09F2C809          ADDW    R9, R9, #0xC8
  08004656  08F10108          ADD.W   R8, R8, #1
  0800465A  BE42              CMP     R6, R7
  0800465C  80F2C980          BGE.W   loc_80047F2  ; XREF OUT: 0x080047F2:loc_80047F2
loc_8004660:
  ; XREF IN: 0x080047C6(Code_Near_Jump)
  08004660  5B1C              ADDS    R3, R3, #1
  08004662  491C              ADDS    R1, R1, #1
  08004664  0498              LDR     R0, [SP,#0x68+var_58]
  08004666  401C              ADDS    R0, R0, #1
  08004668  0490              STR     R0, [SP,#0x68+var_58]
loc_800466A:
  ; XREF IN: 0x08004644(Code_Near_Jump)
  0800466A  0798              LDR     R0, [SP,#0x68+var_4C]
  0800466C  8342              CMP     R3, R0
  0800466E  BCBF              ITT LT
  08004670  9DF86800          LDRBLT.W R0, [SP,#0x68+arg_0]
  08004674  8342              CMPLT   R3, R0
  08004676  80F21A81          BGE.W   loc_80048AE  ; XREF OUT: 0x080048AE:loc_80048AE
  0800467A  08A8              ADD     R0, SP, #0x68+var_48
  0800467C  0026              MOVS    R6, #0
  0800467E  0027              MOVS    R7, #0
  08004680  B446              MOV     R12, R6
  08004682  B646              MOV     LR, R6
  08004684  A0E8C050          STM.W   R0!, {R6,R7,R12,LR}
  08004688  049E              LDR     R6, [SP,#0x68+var_58]
  0800468A  1098              LDR     R0, [SP,#0x68+var_28]
  0800468C  4078              LDRB    R0, [R0,#1]
  0800468E  1718              ADDS    R7, R2, R0
  08004690  FFB2              UXTB    R7, R7
  08004692  9446              MOV     R12, R2
  08004694  BA42              CMP     R2, R7
  08004696  2ADA              BGE     loc_80046EE  ; XREF OUT: 0x080046EE:loc_80046EE
  08004698  08A8              ADD     R0, SP, #0x68+var_48
  0800469A  0CEB000E          ADD.W   LR, R12, R0
loc_800469E:
  ; XREF IN: 0x080046EC(Code_Near_Jump)
  0800469E  B0B2              UXTH    R0, R6
  080046A0  DDF84080          LDR.W   R8, [SP,#0x68+var_28]
  080046A4  D8F80480          LDR.W   R8, [R8,#4]
  080046A8  10F80800          LDRB.W  R0, [R0,R8]
  080046AC  8EF80000          STRB.W  R0, [LR]
  080046B0  9DF86C80          LDRB.W  R8, [SP,#0x68+arg_4]
  080046B4  B8F1000F          CMP.W   R8, #0
  080046B8  1EBF              ITTT NE
  080046BA  20FA08F8          LSRNE.W R8, R0, R8
  080046BE  8EF80080          STRBNE.W R8, [LR]
  080046C2  9445              CMPNE   R12, R2
  080046C4  09D0              BEQ     loc_80046DA  ; XREF OUT: 0x080046DA:loc_80046DA
  080046C6  1EF8018C          LDRB.W  R8, [LR,#-1]
  080046CA  9DF90C90          LDRSB.W R9, [SP,#0x68+var_5C]
  080046CE  00FA09F0          LSL.W   R0, R0, R9
  080046D2  40EA0800          ORR.W   R0, R0, R8
  080046D6  0EF8010C          STRB.W  R0, [LR,#-1]
loc_80046DA:
  ; XREF IN: 0x080046C4(Code_Near_Jump)
  080046DA  1098              LDR     R0, [SP,#0x68+var_28]
  080046DC  0078              LDRB    R0, [R0]
  080046DE  8619              ADDS    R6, R0, R6
  080046E0  B6B2              UXTH    R6, R6
  080046E2  0CF1010C          ADD.W   R12, R12, #1
  080046E6  0EF1010E          ADD.W   LR, LR, #1
  080046EA  BC45              CMP     R12, R7
  080046EC  D7DB              BLT     loc_800469E  ; XREF OUT: 0x0800469E:loc_800469E
loc_80046EE:
  ; XREF IN: 0x08004696(Code_Near_Jump)
  080046EE  1098              LDR     R0, [SP,#0x68+var_28]
  080046F0  4078              LDRB    R0, [R0,#1]
  080046F2  8018              ADDS    R0, R0, R2
  080046F4  461C              ADDS    R6, R0, #1
  080046F6  F6B2              UXTB    R6, R6
  080046F8  9DF87000          LDRB.W  R0, [SP,#0x68+arg_8]
  080046FC  0228              CMP     R0, #2
  080046FE  5AD1              BNE     loc_80047B6  ; XREF OUT: 0x080047B6:loc_80047B6
  08004700  0020              MOVS    R0, #0
  08004702  0CAE              ADD     R6, SP, #0x68+var_38
  08004704  0027              MOVS    R7, #0
  08004706  8446              MOV     R12, R0
  08004708  8646              MOV     LR, R0
  0800470A  8046              MOV     R8, R0
  0800470C  A6E88051          STM.W   R6!, {R7,R8,R12,LR}
  08004710  102A              CMP     R2, #0x10
  08004712  28D2              BCS     loc_8004766  ; XREF OUT: 0x08004766:loc_8004766
  08004714  0CAE              ADD     R6, SP, #0x68+var_38
  08004716  9619              ADDS    R6, R2, R6
  08004718  C2F11007          RSB.W   R7, R2, #0x10
loc_800471C:
  ; XREF IN: 0x08004764(Code_Near_Jump)
  0800471C  C0B2              UXTB    R0, R0
  0800471E  02EB600C          ADD.W   R12, R2, R0,ASR#1
  08004722  1CF805E0          LDRB.W  LR, [R12,R5]
  08004726  5FEAC07C          MOVS.W  R12, R0,LSL#31
  0800472A  48BF              IT MI
  0800472C  4FEA1E1E          MOVMI.W LR, LR,LSR#4
  08004730  4FF0000C          MOV.W   R12, #0
loc_8004734:
  ; XREF IN: 0x0800475C(Code_Near_Jump)
  08004734  96F80080          LDRB.W  R8, [R6]
  08004738  0CEBDC79          ADD.W   R9, R12, R12,LSR#31
  0800473C  4FEA6909          MOV.W   R9, R9,ASR#1
  08004740  4EFA09F9          ASR.W   R9, LR, R9
  08004744  09F00109          AND.W   R9, R9, #1
  08004748  09FA0CF9          LSL.W   R9, R9, R12
  0800474C  49EA0808          ORR.W   R8, R9, R8
  08004750  86F80080          STRB.W  R8, [R6]
  08004754  0CF1010C          ADD.W   R12, R12, #1
  08004758  BCF1080F          CMP.W   R12, #8
  0800475C  EADB              BLT     loc_8004734  ; XREF OUT: 0x08004734:loc_8004734
  0800475E  401C              ADDS    R0, R0, #1
  08004760  761C              ADDS    R6, R6, #1
  08004762  7F1E              SUBS    R7, R7, #1
  08004764  DAD1              BNE     loc_800471C  ; XREF OUT: 0x0800471C:loc_800471C
loc_8004766:
  ; XREF IN: 0x08004712(Code_Near_Jump)
  08004766  9DF83000          LDRB.W  R0, [SP,#0x68+var_38]
  0800476A  8DF82000          STRB.W  R0, [SP,#0x68+var_48]
  0800476E  6078              LDRB    R0, [R4,#1]
  08004770  6870              STRB    R0, [R5,#1]
  08004772  A078              LDRB    R0, [R4,#2]
  08004774  A870              STRB    R0, [R5,#2]
  08004776  E078              LDRB    R0, [R4,#3]
  08004778  E870              STRB    R0, [R5,#3]
  0800477A  2079              LDRB    R0, [R4,#4]
  0800477C  2871              STRB    R0, [R5,#4]
  0800477E  6079              LDRB    R0, [R4,#5]
  08004780  6871              STRB    R0, [R5,#5]
  08004782  A079              LDRB    R0, [R4,#6]
  08004784  A871              STRB    R0, [R5,#6]
  08004786  E079              LDRB    R0, [R4,#7]
  08004788  E871              STRB    R0, [R5,#7]
  0800478A  207A              LDRB    R0, [R4,#8]
  0800478C  2872              STRB    R0, [R5,#8]
  0800478E  607A              LDRB    R0, [R4,#9]
  08004790  6872              STRB    R0, [R5,#9]
  08004792  A07A              LDRB    R0, [R4,#0xA]
  08004794  A872              STRB    R0, [R5,#0xA]
  08004796  E07A              LDRB    R0, [R4,#0xB]
  08004798  E872              STRB    R0, [R5,#0xB]
  0800479A  207B              LDRB    R0, [R4,#0xC]
  0800479C  2873              STRB    R0, [R5,#0xC]
  0800479E  607B              LDRB    R0, [R4,#0xD]
  080047A0  6873              STRB    R0, [R5,#0xD]
  080047A2  A07B              LDRB    R0, [R4,#0xE]
  080047A4  A873              STRB    R0, [R5,#0xE]
  080047A6  E07B              LDRB    R0, [R4,#0xF]
  080047A8  E873              STRB    R0, [R5,#0xF]
  080047AA  1098              LDR     R0, [SP,#0x68+var_28]
  080047AC  4078              LDRB    R0, [R0,#1]
  080047AE  02EB4000          ADD.W   R0, R2, R0,LSL#1
  080047B2  461C              ADDS    R6, R0, #1
  080047B4  F6B2              UXTB    R6, R6
loc_80047B6:
  ; XREF IN: 0x080046FE(Code_Near_Jump)
  080047B6  102E              CMP     R6, #0x10
  080047B8  28BF              IT CS
  080047BA  0F26              MOVCS   R6, #0xF
  080047BC  0191              STR     R1, [SP,#0x68+var_64]
  080047BE  1746              MOV     R7, R2
  080047C0  4FF0000E          MOV.W   LR, #0
  080047C4  BE42              CMP     R6, R7
  080047C6  FFF64BAF          BLT.W   loc_8004660  ; XREF OUT: 0x08004660:loc_8004660
  080047CA  08A8              ADD     R0, SP, #0x68+var_48
  080047CC  07EB0008          ADD.W   R8, R7, R0
  080047D0  C820              MOVS    R0, #0xC8
  080047D2  7843              MULS    R0, R7
  080047D4  DFF89497          LDR.W   R9, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  080047D8  01EB090C          ADD.W   R12, R1, R9
  080047DC  00EB0C09          ADD.W   R9, R0, R12
  080047E0  DFF888C7          LDR.W   R12, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  080047E4  00EB0C0A          ADD.W   R10, R0, R12
  080047E8  5818              ADDS    R0, R3, R1
  080047EA  0090              STR     R0, [SP,#0x68+var_68]
  080047EC  0198              LDR     R0, [SP,#0x68+var_64]
  080047EE  1818              ADDS    R0, R3, R0
  080047F0  0690              STR     R0, [SP,#0x68+var_50]
loc_80047F2:
  ; XREF IN: 0x0800465C(Code_Near_Jump)
  080047F2  0598              LDR     R0, [SP,#0x68+var_54]
  080047F4  C0B2              UXTB    R0, R0
  080047F6  78B1              CBZ     R0, loc_8004818  ; XREF OUT: 0x08004818:loc_8004818
  080047F8  98F80000          LDRB.W  R0, [R8]
  080047FC  DDF814C0          LDR.W   R12, [SP,#0x68+var_54]
  08004800  00FA0CFC          LSL.W   R12, R0, R12
  08004804  4EEA0C0C          ORR.W   R12, LR, R12
  08004808  88F800C0          STRB.W  R12, [R8]
  0800480C  9DF90DC0          LDRSB.W R12, [SP,#0x68+var_5B]
  08004810  40FA0CF0          ASR.W   R0, R0, R12
  08004814  5FFA80FE          UXTB.W  LR, R0
loc_8004818:
  ; XREF IN: 0x080047F6(Code_Near_Jump)
  08004818  9DF87000          LDRB.W  R0, [SP,#0x68+arg_8]
  0800481C  0128              CMP     R0, #1
  0800481E  18BF              IT NE
  08004820  0228              CMPNE   R0, #2
  08004822  30D1              BNE     loc_8004886  ; XREF OUT: 0x08004886:loc_8004886
  08004824  102F              CMP     R7, #0x10
  08004826  BFF410AF          BCS.W   loc_800464A  ; XREF OUT: 0x0800464A:loc_800464A
  0800482A  0698              LDR     R0, [SP,#0x68+var_50]
  0800482C  C828              CMP     R0, #0xC8
  0800482E  11D2              BCS     loc_8004854  ; XREF OUT: 0x08004854:loc_8004854
  08004830  0098              LDR     R0, [SP,#0x68+var_68]
  08004832  10F80AC0          LDRB.W  R12, [R0,R10]
  08004836  98F80000          LDRB.W  R0, [R8]
  0800483A  9DF874B0          LDRB.W  R11, [SP,#0x68+arg_C]
  0800483E  BBF1000F          CMP.W   R11, #0
  08004842  DDF800B0          LDR.W   R11, [SP,#0x68+var_68]
  08004846  0CBF              ITE EQ
  08004848  40EA0C00          ORREQ.W R0, R0, R12
  0800484C  80EA0C00          EORNE.W R0, R0, R12
  08004850  0BF80A00          STRB.W  R0, [R11,R10]
loc_8004854:
  ; XREF IN: 0x0800482E(Code_Near_Jump)
  08004854  0698              LDR     R0, [SP,#0x68+var_50]
  08004856  401C              ADDS    R0, R0, #1
  08004858  C828              CMP     R0, #0xC8
  0800485A  BFF4F6AE          BCS.W   loc_800464A  ; XREF OUT: 0x0800464A:loc_800464A
  0800485E  0098              LDR     R0, [SP,#0x68+var_68]
  08004860  5044              ADD     R0, R10
  08004862  0290              STR     R0, [SP,#0x68+var_60]
  08004864  4078              LDRB    R0, [R0,#1]
  08004866  98F800C0          LDRB.W  R12, [R8]
  0800486A  9DF874B0          LDRB.W  R11, [SP,#0x68+arg_C]
  0800486E  BBF1000F          CMP.W   R11, #0
  08004872  14BF              ITE NE
  08004874  8CEA0000          EORNE.W R0, R12, R0
  08004878  4CEA0000          ORREQ.W R0, R12, R0
  0800487C  DDF808C0          LDR.W   R12, [SP,#0x68+var_60]
  08004880  8CF80100          STRB.W  R0, [R12,#1]
  08004884  E1E6              B       loc_800464A  ; XREF OUT: 0x0800464A:loc_800464A
loc_8004886:
  ; XREF IN: 0x08004822(Code_Near_Jump)
  08004886  102F              CMP     R7, #0x10
  08004888  3CBF              ITT CC
  0800488A  0198              LDRCC   R0, [SP,#0x68+var_64]
  0800488C  C828              CMPCC   R0, #0xC8
  0800488E  BFF4DCAE          BCS.W   loc_800464A  ; XREF OUT: 0x0800464A:loc_800464A
  08004892  98F80000          LDRB.W  R0, [R8]
  08004896  99F800C0          LDRB.W  R12, [R9]
  0800489A  9DF874B0          LDRB.W  R11, [SP,#0x68+arg_C]
  0800489E  BBF1000F          CMP.W   R11, #0
  080048A2  0CBF              ITE EQ
  080048A4  40EA0C00          ORREQ.W R0, R0, R12
  080048A8  80EA0C00          EORNE.W R0, R0, R12
  080048AC  CBE6              B       loc_8004646  ; XREF OUT: 0x08004646:loc_8004646
loc_80048AE:
  ; XREF IN: 0x080045E2(Code_Near_Jump), 0x08004676(Code_Near_Jump)
  080048AE  11B0              ADD     SP, SP, #0x44 ; 'D'
  080048B0  BDE8F08F          POP.W   {R4-R11,PC}
