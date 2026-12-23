; ============================================================================
; Function: sub_80335EA
; Address:  0x080335EA - 0x08033646 (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0x08040E0C (sub_8040DF4) [Code_Near_Call]
; Callees (1):
;   -> 0x08033536 (sub_8033536) [Code_Near_Call]
; ============================================================================

sub_80335EA:
  ; XREF IN: 0x08040E0C(Code_Near_Call)
  080335EA  F0B5              PUSH    {R4-R7,LR}
  080335EC  83B0              SUB     SP, SP, #0xC
  080335EE  1F4C              LDR     R4, =dword_20013440  ; XREF OUT: 0x0803366C:off_803366C, 0x20013440:dword_20013440
  080335F0  2069              LDR     R0, [R4,#(dword_20013450 - 0x20013440)]  ; XREF OUT: 0x20013450:dword_20013450
  080335F2  0190              STR     R0, [SP,#0x20+var_1C]
  080335F4  E068              LDR     R0, [R4,#(dword_2001344C - 0x20013440)]  ; XREF OUT: 0x2001344C:dword_2001344C
  080335F6  0090              STR     R0, [SP,#0x20+var_20]
  080335F8  1B4D              LDR     R5, =off_8066FA4  ; XREF OUT: 0x08033668:off_8033668, 0x08066FA4:off_8066FA4
  080335FA  2069              LDR     R0, [R4,#(dword_20013450 - 0x20013440)]  ; XREF OUT: 0x20013450:dword_20013450
  080335FC  298B              LDRH    R1, [R5,#(word_8066FBC - 0x8066FA4)]  ; XREF OUT: 0x08066FBC:word_8066FBC
  080335FE  0818              ADDS    R0, R1, R0
  08033600  2061              STR     R0, [R4,#(dword_20013450 - 0x20013440)]  ; XREF OUT: 0x20013450:dword_20013450
  08033602  0199              LDR     R1, [SP,#0x20+var_1C]
  08033604  8842              CMP     R0, R1
  08033606  02D2              BCS     loc_803360E  ; XREF OUT: 0x0803360E:loc_803360E
  08033608  E068              LDR     R0, [R4,#(dword_2001344C - 0x20013440)]  ; XREF OUT: 0x2001344C:dword_2001344C
  0803360A  401C              ADDS    R0, R0, #1
  0803360C  E060              STR     R0, [R4,#(dword_2001344C - 0x20013440)]  ; XREF OUT: 0x2001344C:dword_2001344C
loc_803360E:
  ; XREF IN: 0x08033606(Code_Near_Jump)
  0803360E  207B              LDRB    R0, [R4,#(dword_2001344C - 0x20013440)]  ; XREF OUT: 0x2001344C:dword_2001344C
  08033610  C007              LSLS    R0, R0, #0x1F
  08033612  4CBF              ITE MI
  08033614  0826              MOVMI   R6, #8
  08033616  0026              MOVPL   R6, #0
  08033618  2F69              LDR     R7, [R5,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  0803361A  05E0              B       loc_8033628  ; XREF OUT: 0x08033628:loc_8033628
loc_803361C:
  ; XREF IN: 0x0803363C(Code_Near_Jump)
  0803361C  2369              LDR     R3, [R4,#(dword_20013450 - 0x20013440)]  ; XREF OUT: 0x20013450:dword_20013450
  0803361E  9342              CMP     R3, R2
  08033620  10D3              BCC     locret_8033644  ; XREF OUT: 0x08033644:locret_8033644
loc_8033622:
  ; XREF IN: 0x08033642(Code_Near_Jump)
  08033622  00AA              ADD     R2, SP, #0x20+var_20
  08033624  FFF787FF          BL      sub_8033536  ; XREF OUT: 0x08033536:sub_8033536
loc_8033628:
  ; XREF IN: 0x0803361A(Code_Near_Jump)
  08033628  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20013464:byte_20013464
  0803362A  58B1              CBZ     R0, locret_8033644  ; XREF OUT: 0x08033644:locret_8033644
  0803362C  6969              LDR     R1, [R5,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  0803362E  51F82010          LDR.W   R1, [R1,R0,LSL#2]
  08033632  0A68              LDR     R2, [R1]
  08033634  8B79              LDRB    R3, [R1,#6]
  08033636  03F00803          AND.W   R3, R3, #8
  0803363A  B342              CMP     R3, R6
  0803363C  EED0              BEQ     loc_803361C  ; XREF OUT: 0x0803361C:loc_803361C
  0803363E  019B              LDR     R3, [SP,#0x20+var_1C]
  08033640  9342              CMP     R3, R2
  08033642  EED3              BCC     loc_8033622  ; XREF OUT: 0x08033622:loc_8033622
locret_8033644:
  ; XREF IN: 0x08033620(Code_Near_Jump), 0x0803362A(Code_Near_Jump)
  08033644  F7BD              POP     {R0-R2,R4-R7,PC}
