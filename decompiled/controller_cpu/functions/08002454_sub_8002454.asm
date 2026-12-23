; ============================================================================
; Function: sub_8002454
; Address:  0x08002454 - 0x080024CC (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0x080022A0 (sub_8002192) [Code_Near_Call]
; ============================================================================

sub_8002454:
  ; XREF IN: 0x080022A0(Code_Near_Call)
  08002454  F0B4              PUSH    {R4-R7}
  08002456  048C              LDRH    R4, [R0,#0x20]
  08002458  4FF6EF75          MOVW    R5, #0xFFEF
  0800245C  2C40              ANDS    R4, R5
  0800245E  0484              STRH    R4, [R0,#0x20]
  08002460  068B              LDRH    R6, [R0,#0x18]
  08002462  048C              LDRH    R4, [R0,#0x20]
  08002464  0D01              LSLS    R5, R1, #4
  08002466  40F6FF47          MOVW    R7, #0xCFF
  0800246A  3E40              ANDS    R6, R7
  0800246C  46EA0333          ORR.W   R3, R6, R3,LSL#12
  08002470  43EA0222          ORR.W   R2, R3, R2,LSL#8
  08002474  0B4B              LDR     R3, =unk_40012C00  ; XREF OUT: 0x080024A4:off_80024A4, 0x40012C00:unk_40012C00
  08002476  9842              CMP     R0, R3
  08002478  1CBF              ITT NE
  0800247A  0B4B              LDRNE   R3, =unk_40013400  ; XREF OUT: 0x080024A8:off_80024A8, 0x40013400:unk_40013400
  0800247C  9842              CMPNE   R0, R3
  0800247E  0BD0              BEQ     loc_8002498  ; XREF OUT: 0x08002498:loc_8002498
  08002480  B0F1804F          CMP.W   R0, #0x40000000
  08002484  1CBF              ITT NE
  08002486  094B              LDRNE   R3, =TIM3_CR1  ; XREF OUT: 0x080024AC:off_80024AC, 0x40000400:TIM3_CR1
  08002488  9842              CMPNE   R0, R3
  0800248A  05D0              BEQ     loc_8002498  ; XREF OUT: 0x08002498:loc_8002498
  0800248C  084B              LDR     R3, =TIM4_CR1  ; XREF OUT: 0x080024B0:off_80024B0, 0x40000800:TIM4_CR1
  0800248E  9842              CMP     R0, R3
  08002490  1CBF              ITT NE
  08002492  084B              LDRNE   R3, =TIM5_CR1  ; XREF OUT: 0x080024B4:off_80024B4, 0x40000C00:TIM5_CR1
  08002494  9842              CMPNE   R0, R3
  08002496  0FD1              BNE     loc_80024B8  ; XREF OUT: 0x080024B8:loc_80024B8
loc_8002498:
  ; XREF IN: 0x0800247E(Code_Near_Jump), 0x0800248A(Code_Near_Jump)
  08002498  4FF6DF71          MOVW    R1, #0xFFDF
  0800249C  2140              ANDS    R1, R4
  0800249E  2943              ORRS    R1, R5
  080024A0  0EE0              B       loc_80024C0  ; XREF OUT: 0x080024C0:loc_80024C0
off_80024A4:
  ; XREF IN: 0x08002474(Data_Read)
  080024A4  002C0140          DCD unk_40012C00  ; XREF OUT: 0x40012C00:unk_40012C00
off_80024A8:
  ; XREF IN: 0x0800247A(Data_Read)
  080024A8  00340140          DCD unk_40013400  ; XREF OUT: 0x40013400:unk_40013400
off_80024AC:
  ; XREF IN: 0x08002486(Data_Read)
  080024AC  00040040          DCD TIM3_CR1  ; XREF OUT: 0x40000400:TIM3_CR1
off_80024B0:
  ; XREF IN: 0x0800248C(Data_Read)
  080024B0  00080040          DCD TIM4_CR1  ; XREF OUT: 0x40000800:TIM4_CR1
off_80024B4:
  ; XREF IN: 0x08002492(Data_Read)
  080024B4  000C0040          DCD TIM5_CR1  ; XREF OUT: 0x40000C00:TIM5_CR1
loc_80024B8:
  ; XREF IN: 0x08002496(Code_Near_Jump)
  080024B8  4FF65F73          MOVW    R3, #0xFF5F
  080024BC  2340              ANDS    R3, R4
  080024BE  1943              ORRS    R1, R3
loc_80024C0:
  ; XREF IN: 0x080024A0(Code_Near_Jump)
  080024C0  41F01001          ORR.W   R1, R1, #0x10
  080024C4  0283              STRH    R2, [R0,#0x18]
  080024C6  0184              STRH    R1, [R0,#0x20]
  080024C8  F0BC              POP     {R4-R7}
  080024CA  7047              BX      LR
