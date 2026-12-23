; ============================================================================
; Function: sub_80020CA
; Address:  0x080020CA - 0x0800213C (size=114 bytes, chunks=1)
; Callers (2):
;   <- 0x08001B36 (sub_8001AF4) [Code_Near_Call]
;   <- 0x08002190 (sub_800213C) [Code_Near_Jump]
; ============================================================================

sub_80020CA:
  ; XREF IN: 0x08001B36(Code_Near_Call)
  080020CA  70B4              PUSH    {R4-R6}
  080020CC  028C              LDRH    R2, [R0,#0x20]
  080020CE  4FF6FF63          MOVW    R3, #0xFEFF
  080020D2  1A40              ANDS    R2, R3
  080020D4  0284              STRH    R2, [R0,#0x20]
  080020D6  048C              LDRH    R4, [R0,#0x20]
  080020D8  8288              LDRH    R2, [R0,#4]
  080020DA  838B              LDRH    R3, [R0,#0x1C]
  080020DC  4FF68C75          MOVW    R5, #0xFF8C
  080020E0  2B40              ANDS    R3, R5
  080020E2  0D88              LDRH    R5, [R1]
  080020E4  2B43              ORRS    R3, R5
  080020E6  4FF6FF55          MOVW    R5, #0xFDFF
  080020EA  2C40              ANDS    R4, R5
  080020EC  0D89              LDRH    R5, [R1,#8]
  080020EE  4E88              LDRH    R6, [R1,#2]
  080020F0  3543              ORRS    R5, R6
  080020F2  44EA0524          ORR.W   R4, R4, R5,LSL#8
  080020F6  DFF81C53          LDR.W   R5, =unk_40012C00  ; XREF OUT: 0x08002414:off_8002414, 0x40012C00:unk_40012C00
  080020FA  A842              CMP     R0, R5
  080020FC  1CBF              ITT NE
  080020FE  DFF82C53          LDRNE.W R5, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  08002102  A842              CMPNE   R0, R5
  08002104  13D1              BNE     loc_800212E  ; XREF OUT: 0x0800212E:loc_800212E
  08002106  4FF2FF75          MOVW    R5, #0xF7FF
  0800210A  2C40              ANDS    R4, R5
  0800210C  4D89              LDRH    R5, [R1,#0xA]
  0800210E  44EA0524          ORR.W   R4, R4, R5,LSL#8
  08002112  4FF6FF35          MOVW    R5, #0xFBFF
  08002116  2C40              ANDS    R4, R5
  08002118  8D88              LDRH    R5, [R1,#4]
  0800211A  44EA0524          ORR.W   R4, R4, R5,LSL#8
  0800211E  4CF6FF75          MOVW    R5, #0xCFFF
  08002122  2A40              ANDS    R2, R5
  08002124  8D89              LDRH    R5, [R1,#0xC]
  08002126  CE89              LDRH    R6, [R1,#0xE]
  08002128  3543              ORRS    R5, R6
  0800212A  42EA0512          ORR.W   R2, R2, R5,LSL#4
loc_800212E:
  ; XREF IN: 0x08002104(Code_Near_Jump)
  0800212E  8280              STRH    R2, [R0,#4]
  08002130  8383              STRH    R3, [R0,#0x1C]
  08002132  C988              LDRH    R1, [R1,#6]
  08002134  8187              STRH    R1, [R0,#0x3C]
loc_8002136:
  ; XREF IN: 0x08002190(Code_Near_Jump)
  08002136  0484              STRH    R4, [R0,#0x20]
  08002138  70BC              POP     {R4-R6}
  0800213A  7047              BX      LR
