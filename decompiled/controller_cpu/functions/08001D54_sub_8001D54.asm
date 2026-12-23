; ============================================================================
; Function: sub_8001D54
; Address:  0x08001D54 - 0x08001E1E (size=202 bytes, chunks=1)
; Callers (2):
;   <- 0x08031218 (sub_80311C4) [Code_Near_Call]
;   <- 0x0803125E (sub_80311C4) [Code_Near_Call]
; ============================================================================

sub_8001D54:
  ; XREF IN: 0x08001CBA(Data_Offset)
  08001D54  0204              LSLS    R2, R0, #0x10
  08001D56  0608              LSRS    R6, R0, #0x20 ; ' '
loc_8001D58:
  ; XREF IN: 0x08031218(Code_Near_Call), 0x0803125E(Code_Near_Call)
  08001D58  2DE9F041          PUSH.W  {R4-R8,LR}
  08001D5C  0022              MOVS    R2, #0
  08001D5E  91F90340          LDRSB.W R4, [R1,#3]
  08001D62  04F00F03          AND.W   R3, R4, #0xF
  08001D66  E406              LSLS    R4, R4, #0x1B
  08001D68  44BF              ITT MI
  08001D6A  91F90240          LDRSBMI.W R4, [R1,#2]
  08001D6E  2343              ORRMI   R3, R4
  08001D70  0C88              LDRH    R4, [R1]
  08001D72  E5B2              UXTB    R5, R4
  08001D74  25B3              CBZ     R5, loc_8001DC0  ; XREF OUT: 0x08001DC0:loc_8001DC0
  08001D76  D0F800C0          LDR.W   R12, [R0]
  08001D7A  0125              MOVS    R5, #1
  08001D7C  0F26              MOVS    R6, #0xF
loc_8001D7E:
  ; XREF IN: 0x08001DBA(Code_Near_Jump)
  08001D7E  05FA02F7          LSL.W   R7, R5, R2
  08001D82  BE46              MOV     LR, R7
  08001D84  0EEA0408          AND.W   R8, LR, R4
  08001D88  F045              CMP     R8, LR
  08001D8A  14D1              BNE     loc_8001DB6  ; XREF OUT: 0x08001DB6:loc_8001DB6
  08001D8C  4FEA820E          MOV.W   LR, R2,LSL#2
  08001D90  06FA0EF8          LSL.W   R8, R6, LR
  08001D94  2CEA080C          BIC.W   R12, R12, R8
  08001D98  03FA0EFE          LSL.W   LR, R3, LR
  08001D9C  4EEA0C0C          ORR.W   R12, LR, R12
  08001DA0  91F903E0          LDRSB.W LR, [R1,#3]
  08001DA4  BEF1280F          CMP.W   LR, #0x28 ; '('
  08001DA8  08BF              IT EQ
  08001DAA  4761              STREQ   R7, [R0,#0x14]
  08001DAC  03D0              BEQ     loc_8001DB6  ; XREF OUT: 0x08001DB6:loc_8001DB6
  08001DAE  BEF1480F          CMP.W   LR, #0x48 ; 'H'
  08001DB2  08BF              IT EQ
  08001DB4  0761              STREQ   R7, [R0,#0x10]
loc_8001DB6:
  ; XREF IN: 0x08001D8A(Code_Near_Jump), 0x08001DAC(Code_Near_Jump)
  08001DB6  521C              ADDS    R2, R2, #1
  08001DB8  082A              CMP     R2, #8
  08001DBA  E0D3              BCC     loc_8001D7E  ; XREF OUT: 0x08001D7E:loc_8001D7E
  08001DBC  C0F800C0          STR.W   R12, [R0]
loc_8001DC0:
  ; XREF IN: 0x08001D74(Code_Near_Jump)
  08001DC0  4FF48072          MOV.W   R2, #0x100
  08001DC4  9442              CMP     R4, R2
  08001DC6  28D3              BCC     locret_8001E1A  ; XREF OUT: 0x08001E1A:locret_8001E1A
  08001DC8  D0F804C0          LDR.W   R12, [R0,#4]
  08001DCC  0022              MOVS    R2, #0
  08001DCE  0125              MOVS    R5, #1
  08001DD0  0F26              MOVS    R6, #0xF
loc_8001DD2:
  ; XREF IN: 0x08001E14(Code_Near_Jump)
  08001DD2  02F10807          ADD.W   R7, R2, #8
  08001DD6  05FA07F7          LSL.W   R7, R5, R7
  08001DDA  BE46              MOV     LR, R7
  08001DDC  0EEA0408          AND.W   R8, LR, R4
  08001DE0  F045              CMP     R8, LR
  08001DE2  15D1              BNE     loc_8001E10  ; XREF OUT: 0x08001E10:loc_8001E10
  08001DE4  4FEA820E          MOV.W   LR, R2,LSL#2
  08001DE8  06FA0EF8          LSL.W   R8, R6, LR
  08001DEC  2CEA080C          BIC.W   R12, R12, R8
  08001DF0  03FA0EFE          LSL.W   LR, R3, LR
  08001DF4  4EEA0C0C          ORR.W   R12, LR, R12
  08001DF8  91F903E0          LDRSB.W LR, [R1,#3]
  08001DFC  BEF1280F          CMP.W   LR, #0x28 ; '('
  08001E00  08BF              IT EQ
  08001E02  4761              STREQ   R7, [R0,#0x14]
  08001E04  91F903E0          LDRSB.W LR, [R1,#3]
  08001E08  BEF1480F          CMP.W   LR, #0x48 ; 'H'
  08001E0C  08BF              IT EQ
  08001E0E  0761              STREQ   R7, [R0,#0x10]
loc_8001E10:
  ; XREF IN: 0x08001DE2(Code_Near_Jump)
  08001E10  521C              ADDS    R2, R2, #1
  08001E12  082A              CMP     R2, #8
  08001E14  DDD3              BCC     loc_8001DD2  ; XREF OUT: 0x08001DD2:loc_8001DD2
  08001E16  C0F804C0          STR.W   R12, [R0,#4]
locret_8001E1A:
  ; XREF IN: 0x08001DC6(Code_Near_Jump)
  08001E1A  BDE8F081          POP.W   {R4-R8,PC}
