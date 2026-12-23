; ============================================================================
; Function: sub_80023B0
; Address:  0x080023B0 - 0x08002412 (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0x08002292 (sub_8002192) [Code_Near_Call]
; ============================================================================

sub_80023B0:
  ; XREF IN: 0x08002292(Code_Near_Call)
  080023B0  70B4              PUSH    {R4-R6}
  080023B2  048C              LDRH    R4, [R0,#0x20]
  080023B4  4FF6FE75          MOVW    R5, #0xFFFE
  080023B8  2C40              ANDS    R4, R5
  080023BA  0484              STRH    R4, [R0,#0x20]
  080023BC  058B              LDRH    R5, [R0,#0x18]
  080023BE  048C              LDRH    R4, [R0,#0x20]
  080023C0  4FF60C76          MOVW    R6, #0xFF0C
  080023C4  3540              ANDS    R5, R6
  080023C6  2A43              ORRS    R2, R5
  080023C8  42EA0312          ORR.W   R2, R2, R3,LSL#4
  080023CC  114B              LDR     R3, =unk_40012C00  ; XREF OUT: 0x08002414:off_8002414, 0x40012C00:unk_40012C00
  080023CE  9842              CMP     R0, R3
  080023D0  1CBF              ITT NE
  080023D2  164B              LDRNE   R3, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  080023D4  9842              CMPNE   R0, R3
  080023D6  0BD0              BEQ     loc_80023F0  ; XREF OUT: 0x080023F0:loc_80023F0
  080023D8  B0F1804F          CMP.W   R0, #0x40000000
  080023DC  1CBF              ITT NE
  080023DE  0E4B              LDRNE   R3, =TIM3_CR1  ; XREF OUT: 0x08002418:off_8002418, 0x40000400:TIM3_CR1
  080023E0  9842              CMPNE   R0, R3
  080023E2  05D0              BEQ     loc_80023F0  ; XREF OUT: 0x080023F0:loc_80023F0
  080023E4  0D4B              LDR     R3, =TIM4_CR1  ; XREF OUT: 0x0800241C:off_800241C, 0x40000800:TIM4_CR1
  080023E6  9842              CMP     R0, R3
  080023E8  1CBF              ITT NE
  080023EA  0D4B              LDRNE   R3, =TIM5_CR1  ; XREF OUT: 0x08002420:off_8002420, 0x40000C00:TIM5_CR1
  080023EC  9842              CMPNE   R0, R3
  080023EE  06D1              BNE     loc_80023FE  ; XREF OUT: 0x080023FE:loc_80023FE
loc_80023F0:
  ; XREF IN: 0x080023D6(Code_Near_Jump), 0x080023E2(Code_Near_Jump)
  080023F0  4FF6FD73          MOVW    R3, #0xFFFD
  080023F4  2340              ANDS    R3, R4
  080023F6  41F00101          ORR.W   R1, R1, #1
  080023FA  1943              ORRS    R1, R3
  080023FC  05E0              B       loc_800240A  ; XREF OUT: 0x0800240A:loc_800240A
loc_80023FE:
  ; XREF IN: 0x080023EE(Code_Near_Jump)
  080023FE  4FF6F573          MOVW    R3, #0xFFF5
  08002402  2340              ANDS    R3, R4
  08002404  1943              ORRS    R1, R3
  08002406  41F00101          ORR.W   R1, R1, #1
loc_800240A:
  ; XREF IN: 0x080023FC(Code_Near_Jump)
  0800240A  0283              STRH    R2, [R0,#0x18]
  0800240C  0184              STRH    R1, [R0,#0x20]
  0800240E  70BC              POP     {R4-R6}
  08002410  7047              BX      LR
