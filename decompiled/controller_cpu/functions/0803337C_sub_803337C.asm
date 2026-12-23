; ============================================================================
; Function: sub_803337C
; Address:  0x0803337C - 0x080333F0 (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0x08033126 (sub_8033114) [Code_Near_Call]
; ============================================================================

sub_803337C:
  ; XREF IN: 0x08033126(Code_Near_Call)
  0803337C  70B5              PUSH    {R4-R6,LR}
  0803337E  3348              LDR     R0, =SCB_AIRCR  ; XREF OUT: 0x0803344C:off_803344C, 0xE000ED0C:SCB_AIRCR
  08033380  0068              LDR     R0, [R0]  ; XREF OUT: 0xE000ED0C:SCB_AIRCR
  08033382  C0F30220          UBFX.W  R0, R0, #8, #3
  08033386  3249              LDR     R1, =dword_20013440  ; XREF OUT: 0x08033450:off_8033450, 0x20013440:dword_20013440
  08033388  0728              CMP     R0, #7
  0803338A  08BF              IT EQ
  0803338C  6FF01000          MOVEQ   R0, #0xFFFFFFEF
  08033390  08D0              BEQ     loc_80333A4  ; XREF OUT: 0x080333A4:loc_80333A4
  08033392  0FF2D002          ADR.W   R2, unk_8033464  ; XREF OUT: 0x08033464:unk_8033464
  08033396  825C              LDRB    R2, [R0,R2]
  08033398  CA61              STR     R2, [R1,#(dword_2001345C - 0x20013440)]  ; XREF OUT: 0x2001345C:dword_2001345C
  0803339A  0FF2C002          ADR.W   R2, unk_803345C  ; XREF OUT: 0x0803345C:unk_803345C
  0803339E  805C              LDRB    R0, [R0,R2]
  080333A0  0862              STR     R0, [R1,#(dword_20013460 - 0x20013440)]  ; XREF OUT: 0x20013460:dword_20013460
  080333A2  0020              MOVS    R0, #0
loc_80333A4:
  ; XREF IN: 0x08033390(Code_Near_Jump)
  080333A4  2B4A              LDR     R2, =dword_E000E004  ; XREF OUT: 0x08033454:off_8033454, 0xE000E004:dword_E000E004
  080333A6  1268              LDR     R2, [R2]  ; XREF OUT: 0xE000E004:dword_E000E004
  080333A8  521C              ADDS    R2, R2, #1
  080333AA  0023              MOVS    R3, #0
  080333AC  2A4C              LDR     R4, =NVIC_IPR0  ; XREF OUT: 0x08033458:off_8033458, 0xE000E400:NVIC_IPR0
  080333AE  1BE0              B       loc_80333E8  ; XREF OUT: 0x080333E8:loc_80333E8
loc_80333B0:
  ; XREF IN: 0x080333EC(Code_Near_Jump)
  080333B0  54F82350          LDR.W   R5, [R4,R3,LSL#2]
  080333B4  EEB2              UXTB    R6, R5
  080333B6  0EB9              CBNZ    R6, loc_80333BC  ; XREF OUT: 0x080333BC:loc_80333BC
  080333B8  0E6A              LDR     R6, [R1,#(dword_20013460 - 0x20013440)]  ; XREF OUT: 0x20013460:dword_20013460
  080333BA  3543              ORRS    R5, R6
loc_80333BC:
  ; XREF IN: 0x080333B6(Code_Near_Jump)
  080333BC  4FF47F46          MOV.W   R6, #0xFF00
  080333C0  3542              TST     R5, R6
  080333C2  04BF              ITT EQ
  080333C4  0E6A              LDREQ   R6, [R1,#(dword_20013460 - 0x20013440)]  ; XREF OUT: 0x20013460:dword_20013460
  080333C6  45EA0625          ORREQ.W R5, R5, R6,LSL#8
  080333CA  15F47F0F          TST.W   R5, #0xFF0000
  080333CE  04BF              ITT EQ
  080333D0  0E6A              LDREQ   R6, [R1,#(dword_20013460 - 0x20013440)]  ; XREF OUT: 0x20013460:dword_20013460
  080333D2  45EA0645          ORREQ.W R5, R5, R6,LSL#16
  080333D6  15F07F4F          TST.W   R5, #0xFF000000
  080333DA  04BF              ITT EQ
  080333DC  0E6A              LDREQ   R6, [R1,#(dword_20013460 - 0x20013440)]  ; XREF OUT: 0x20013460:dword_20013460
  080333DE  45EA0665          ORREQ.W R5, R5, R6,LSL#24
  080333E2  44F82350          STR.W   R5, [R4,R3,LSL#2]
  080333E6  5B1C              ADDS    R3, R3, #1
loc_80333E8:
  ; XREF IN: 0x080333AE(Code_Near_Jump)
  080333E8  B3EBC20F          CMP.W   R3, R2,LSL#3
  080333EC  E0DB              BLT     loc_80333B0  ; XREF OUT: 0x080333B0:loc_80333B0
  080333EE  70BD              POP     {R4-R6,PC}
