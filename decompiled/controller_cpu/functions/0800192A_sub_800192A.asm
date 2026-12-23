; ============================================================================
; Function: sub_800192A
; Address:  0x0800192A - 0x080019BE (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0x08001C14 (sub_8001BDC) [Code_Near_Call]
; Callees (1):
;   -> 0x08001C3C (sub_8001C3C) [Code_Near_Call]
; ============================================================================

sub_800192A:
  ; XREF IN: 0x08001C14(Code_Near_Call)
  0800192A  30B5              PUSH    {R4,R5,LR}
  0800192C  85B0              SUB     SP, SP, #0x14
  0800192E  0446              MOV     R4, R0
  08001930  0D46              MOV     R5, R1
  08001932  208A              LDRH    R0, [R4,#0x10]
  08001934  4CF6FF71          MOVW    R1, #0xCFFF
  08001938  0840              ANDS    R0, R1
  0800193A  E988              LDRH    R1, [R5,#6]
  0800193C  0843              ORRS    R0, R1
  0800193E  2082              STRH    R0, [R4,#0x10]
  08001940  A089              LDRH    R0, [R4,#0xC]
  08001942  4EF6F311          MOVW    R1, #0xE9F3
  08001946  0840              ANDS    R0, R1
  08001948  A988              LDRH    R1, [R5,#4]
  0800194A  0843              ORRS    R0, R1
  0800194C  2989              LDRH    R1, [R5,#8]
  0800194E  0843              ORRS    R0, R1
  08001950  6989              LDRH    R1, [R5,#0xA]
  08001952  0843              ORRS    R0, R1
  08001954  A081              STRH    R0, [R4,#0xC]
  08001956  A08A              LDRH    R0, [R4,#0x14]
  08001958  4FF6FF41          MOVW    R1, #0xFCFF
  0800195C  0840              ANDS    R0, R1
  0800195E  A989              LDRH    R1, [R5,#0xC]
  08001960  0843              ORRS    R0, R1
  08001962  A082              STRH    R0, [R4,#0x14]
  08001964  00A8              ADD     R0, SP, #0x20+var_20
  08001966  00F069F9          BL      sub_8001C3C  ; XREF OUT: 0x08001C3C:sub_8001C3C
  0800196A  1548              LDR     R0, =USART1_SR  ; XREF OUT: 0x080019C0:off_80019C0, 0x40013800:USART1_SR
  0800196C  8442              CMP     R4, R0
  0800196E  0CBF              ITE EQ
  08001970  0398              LDREQ   R0, [SP,#0x20+var_14]
  08001972  0298              LDRNE   R0, [SP,#0x20+var_18]
  08001974  2968              LDR     R1, [R5]
  08001976  1922              MOVS    R2, #0x19
  08001978  5043              MULS    R0, R2
  0800197A  A289              LDRH    R2, [R4,#0xC]
  0800197C  1204              LSLS    R2, R2, #0x10
  0800197E  4CBF              ITE MI
  08001980  4900              LSLMI   R1, R1, #1
  08001982  8900              LSLPL   R1, R1, #2
  08001984  B0FBF1F1          UDIV.W  R1, R0, R1
  08001988  6422              MOVS    R2, #0x64 ; 'd'
  0800198A  B1FBF2F0          UDIV.W  R0, R1, R2
  0800198E  0001              LSLS    R0, R0, #4
  08001990  0309              LSRS    R3, R0, #4
  08001992  02FB1311          MLS.W   R1, R2, R3, R1
  08001996  A389              LDRH    R3, [R4,#0xC]
  08001998  1B04              LSLS    R3, R3, #0x10
  0800199A  06D5              BPL     loc_80019AA  ; XREF OUT: 0x080019AA:loc_80019AA
  0800199C  C900              LSLS    R1, R1, #3
  0800199E  3231              ADDS    R1, #0x32 ; '2'
  080019A0  B1FBF2F1          UDIV.W  R1, R1, R2
  080019A4  01F00701          AND.W   R1, R1, #7
  080019A8  05E0              B       loc_80019B6  ; XREF OUT: 0x080019B6:loc_80019B6
loc_80019AA:
  ; XREF IN: 0x0800199A(Code_Near_Jump)
  080019AA  0901              LSLS    R1, R1, #4
  080019AC  3231              ADDS    R1, #0x32 ; '2'
  080019AE  B1FBF2F1          UDIV.W  R1, R1, R2
  080019B2  01F00F01          AND.W   R1, R1, #0xF
loc_80019B6:
  ; XREF IN: 0x080019A8(Code_Near_Jump)
  080019B6  0843              ORRS    R0, R1
  080019B8  2081              STRH    R0, [R4,#8]
  080019BA  05B0              ADD     SP, SP, #0x14
  080019BC  30BD              POP     {R4,R5,PC}
