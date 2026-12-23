; ============================================================================
; Function: sub_8040DF4
; Address:  0x08040DF4 - 0x08040E68 (size=116 bytes, chunks=1)
; Callees (3):
;   -> 0x080335EA (sub_80335EA) [Code_Near_Call]
;   -> 0x08040C88 (sub_8040C7A) [Code_Near_Jump]
;   -> 0x08040C7A (sub_8040C7A) [Code_Near_Jump]
; ============================================================================

sub_8040DF4:
  ; XREF IN: 0x08040E18(Code_Near_Jump), 0x08040EC4(Data_Offset)
  08040DF4  187A              LDRB    R0, [R3,#8]
  08040DF6  90F0000F          TEQ.W   R0, #0
  08040DFA  0ED0              BEQ     loc_8040E1A  ; XREF OUT: 0x08040E1A:loc_8040E1A
  08040DFC  A0F10100          SUB.W   R0, R0, #1
  08040E00  1872              STRB    R0, [R3,#8]
  08040E02  4FF00100          MOV.W   R0, #1
  08040E06  0CB4              PUSH    {R2,R3}
  08040E08  D870              STRB    R0, [R3,#3]
  08040E0A  1A71              STRB    R2, [R3,#4]
  08040E0C  F2F7EDFB          BL      sub_80335EA  ; XREF OUT: 0x080335EA:sub_80335EA
  08040E10  4FF00000          MOV.W   R0, #0
  08040E14  0CBC              POP     {R2,R3}
  08040E16  D870              STRB    R0, [R3,#3]
  08040E18  ECE7              B       sub_8040DF4  ; XREF OUT: 0x08040DF4:sub_8040DF4
loc_8040E1A:
  ; XREF IN: 0x08040DFA(Code_Near_Jump)
  08040E1A  5889              LDRH    R0, [R3,#0xA]
  08040E1C  90F0000F          TEQ.W   R0, #0
  08040E20  3FF432AF          BEQ.W   loc_8040C88  ; XREF OUT: 0x08040C88:loc_8040C88
  08040E24  2149              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08040EAC:off_8040EAC, 0x08066FA4:off_8066FA4
  08040E26  4969              LDR     R1, [R1,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08040E28  51F82010          LDR.W   R1, [R1,R0,LSL#2]
  08040E2C  C868              LDR     R0, [R1,#0xC]
  08040E2E  90F0000F          TEQ.W   R0, #0
  08040E32  7FF429AF          BNE.W   loc_8040C88  ; XREF OUT: 0x08040C88:loc_8040C88
  08040E36  01BC              POP     {R0}
  08040E38  92F0000F          TEQ.W   R2, #0
  08040E3C  8546              MOV     SP, R0
  08040E3E  12D1              BNE     loc_8040E66  ; XREF OUT: 0x08040E66:loc_8040E66
  08040E40  1A78              LDRB    R2, [R3]
  08040E42  5878              LDRB    R0, [R3,#1]
  08040E44  40EA0200          ORR.W   R0, R0, R2
  08040E48  9A78              LDRB    R2, [R3,#2]
  08040E4A  1043              ORRS    R0, R2
  08040E4C  0BD1              BNE     loc_8040E66  ; XREF OUT: 0x08040E66:loc_8040E66
  08040E4E  DA79              LDRB    R2, [R3,#7]
  08040E50  92F0010F          TEQ.W   R2, #1
  08040E54  07D1              BNE     loc_8040E66  ; XREF OUT: 0x08040E66:loc_8040E66
  08040E56  2DE9F00F          PUSH.W  {R4-R11}
  08040E5A  6A46              MOV     R2, SP
  08040E5C  4FF00103          MOV.W   R3, #1
  08040E60  CA60              STR     R2, [R1,#0xC]
  08040E62  CB71              STRB    R3, [R1,#7]
  08040E64  09E7              B       sub_8040C7A  ; XREF OUT: 0x08040C7A:sub_8040C7A
loc_8040E66:
  ; XREF IN: 0x08040E3E(Code_Near_Jump), 0x08040E4C(Code_Near_Jump), 0x08040E54(Code_Near_Jump)
  08040E66  01DF              SVC     1
