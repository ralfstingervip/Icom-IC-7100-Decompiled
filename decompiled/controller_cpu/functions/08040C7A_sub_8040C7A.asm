; ============================================================================
; Function: sub_8040C7A
; Address:  0x08040C7A - 0x08040D2A (size=176 bytes, chunks=1)
; Callers (7):
;   <- 0x0803324E (sub_8033114) [Code_Near_Call]
;   <- 0x08040C78 (sub_8040C3C) [Code_Near_Jump]
;   <- 0x08040E20 (sub_8040DF4) [Code_Near_Jump]
;   <- 0x08040E32 (sub_8040DF4) [Code_Near_Jump]
;   <- 0x08040E64 (sub_8040DF4) [Code_Near_Jump]
;   <- 0x08040E70 (sub_8040E68) [Code_Near_Jump]
;   <- 0x08067046 (sub_8066FC0) [Code_Near_Call]
; Callees (1):
;   -> 0x080332A0 (sub_80332A0) [Code_Near_Call]
; ============================================================================

sub_8040C7A:
  ; XREF IN: 0x0803324E(Code_Near_Call), 0x08040C78(Code_Near_Jump), 0x08040E64(Code_Near_Jump), 0x08040E70(Code_Near_Jump), 0x08067046(Code_Near_Call)
  08040C7A  8E4A              LDR     R2, =0x20014000  ; XREF OUT: 0x08040EB4:dword_8040EB4
  08040C7C  8C4B              LDR     R3, =dword_20013440  ; XREF OUT: 0x08040EB0:off_8040EB0, 0x20013440:dword_20013440
  08040C7E  4FF00000          MOV.W   R0, #0
  08040C82  9546              MOV     SP, R2
  08040C84  D871              STRB    R0, [R3,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
  08040C86  5881              STRH    R0, [R3,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
loc_8040C88:
  ; XREF IN: 0x08040E20(Code_Near_Jump), 0x08040E32(Code_Near_Jump)
  08040C88  4FF00000          MOV.W   R0, #0
  08040C8C  80F31188          MSR.W   BASEPRI, R0
  08040C90  864D              LDR     R5, =off_8066FA4  ; XREF OUT: 0x08040EAC:off_8040EAC, 0x08066FA4:off_8066FA4
  08040C92  2846              MOV     R0, R5
  08040C94  F2F704FB          BL      sub_80332A0  ; XREF OUT: 0x080332A0:sub_80332A0
  08040C98  90F0000F          TEQ.W   R0, #0
  08040C9C  37D0              BEQ     loc_8040D0E  ; XREF OUT: 0x08040D0E:loc_8040D0E
  08040C9E  6969              LDR     R1, [R5,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08040CA0  51F82020          LDR.W   R2, [R1,R0,LSL#2]
  08040CA4  8249              LDR     R1, =dword_20013440  ; XREF OUT: 0x08040EB0:off_8040EB0, 0x20013440:dword_20013440
  08040CA6  D479              LDRB    R4, [R2,#7]
  08040CA8  D368              LDR     R3, [R2,#0xC]
  08040CAA  94F0020F          TEQ.W   R4, #2
  08040CAE  04D0              BEQ     loc_8040CBA  ; XREF OUT: 0x08040CBA:loc_8040CBA
  08040CB0  94F0030F          TEQ.W   R4, #3
  08040CB4  02D0              BEQ     loc_8040CBC  ; XREF OUT: 0x08040CBC:loc_8040CBC
  08040CB6  B3E8F00F          LDM.W   R3!, {R4-R11}
loc_8040CBA:
  ; XREF IN: 0x08040CAE(Code_Near_Jump)
  08040CBA  00DF              SVC     0
loc_8040CBC:
  ; XREF IN: 0x08040CB4(Code_Near_Jump)
  08040CBC  6E68              LDR     R6, [R5,#4]
  08040CBE  56F82040          LDR.W   R4, [R6,R0,LSL#2]
  08040CC2  7D4D              LDR     R5, =(sub_8066FC0+1)  ; XREF OUT: 0x08040EB8:off_8040EB8, 0x08066FC1
  08040CC4  6668              LDR     R6, [R4,#4]
  08040CC6  7D4F              LDR     R7, =0x1000000  ; XREF OUT: 0x08040EBC:dword_8040EBC
  08040CC8  23E9E000          STMDB.W R3!, {R5-R7}
  08040CCC  A3F11003          SUB.W   R3, R3, #0x10
  08040CD0  7B4D              LDR     R5, =0xFFFFFFF9  ; XREF OUT: 0x08040EC0:dword_8040EC0
  08040CD2  2668              LDR     R6, [R4]
  08040CD4  23E96000          STMDB.W R3!, {R5,R6}
  08040CD8  A3F10403          SUB.W   R3, R3, #4
  08040CDC  00DF              SVC     0
  08040CDE  0FBC              POP     {R0-R3}
  08040CE0  4881              STRH    R0, [R1,#0xA]
  08040CE2  507A              LDRB    R0, [R2,#9]
  08040CE4  D3F804E0          LDR.W   LR, [R3,#4]
  08040CE8  03F10803          ADD.W   R3, R3, #8
  08040CEC  9D46              MOV     SP, R3
  08040CEE  4FF00003          MOV.W   R3, #0
  08040CF2  4872              STRB    R0, [R1,#9]
  08040CF4  D360              STR     R3, [R2,#0xC]
  08040CF6  7047              BX      LR
loc_8040CF8:
  ; XREF IN: 0x08040EA8(Data_Offset)
  08040CF8  0799              LDR     R1, [SP,#-0x10+arg_2C]
  08040CFA  11F4007F          TST.W   R1, #0x200
  08040CFE  0CBF              ITE EQ
  08040D00  08B0              ADDEQ   SP, SP, #0x20 ; ' '
  08040D02  09B0              ADDNE   SP, SP, #0x24 ; '$'
  08040D04  BDE80140          POP.W   {R0,LR}
  08040D08  80F31188          MSR.W   BASEPRI, R0
  08040D0C  7047              BX      LR
loc_8040D0E:
  ; XREF IN: 0x08040C9C(Code_Near_Jump), 0x08040D26(Code_Near_Jump)
  08040D0E  EA68              LDR     R2, [R5,#(off_8066FB0 - 0x8066FA4)]  ; XREF OUT: 0x08066FB0:off_8066FB0
  08040D10  2969              LDR     R1, [R5,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08040D12  92F0000F          TEQ.W   R2, #0
  08040D16  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20013464:byte_20013464
  08040D18  06D0              BEQ     loc_8040D28  ; XREF OUT: 0x08040D28:loc_8040D28
  08040D1A  90F0000F          TEQ.W   R0, #0
  08040D1E  01D0              BEQ     loc_8040D24  ; XREF OUT: 0x08040D24:loc_8040D24
  08040D20  4FF00100          MOV.W   R0, #1
loc_8040D24:
  ; XREF IN: 0x08040D1E(Code_Near_Jump)
  08040D24  9047              BLX     R2
  08040D26  F2E7              B       loc_8040D0E  ; XREF OUT: 0x08040D0E:loc_8040D0E
loc_8040D28:
  ; XREF IN: 0x08040D18(Code_Near_Jump), 0x08040D28(Code_Near_Jump)
  08040D28  FEE7              B       loc_8040D28  ; XREF OUT: 0x08040D28:loc_8040D28
