; ============================================================================
; Function: sub_8060C8E
; Address:  0x08060C8E - 0x08060CC0 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF24 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060C8E:
  ; XREF IN: 0x0805FF24(Code_Near_Call)
  08060C8E  F8B5              PUSH    {R3-R7,LR}
  08060C90  0446              MOV     R4, R0
  08060C92  0D46              MOV     R5, R1
  08060C94  1646              MOV     R6, R2
  08060C96  1123              MOVS    R3, #0x11
  08060C98  0FF25852          ADR.W   R2, unk_80611F4  ; XREF OUT: 0x080611F4:unk_80611F4
  08060C9C  00F04AF8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060CA0  0746              MOV     R7, R0
  08060CA2  6F2F              CMP     R7, #0x6F ; 'o'
  08060CA4  08D1              BNE     loc_8060CB8  ; XREF OUT: 0x08060CB8:loc_8060CB8
  08060CA6  0523              MOVS    R3, #5
  08060CA8  0FF2A052          ADR.W   R2, unk_806124C  ; XREF OUT: 0x0806124C:unk_806124C
  08060CAC  2946              MOV     R1, R5
  08060CAE  2046              MOV     R0, R4
  08060CB0  00F040F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060CB4  B070              STRB    R0, [R6,#2]
  08060CB6  01E0              B       loc_8060CBC  ; XREF OUT: 0x08060CBC:loc_8060CBC
loc_8060CB8:
  ; XREF IN: 0x08060CA4(Code_Near_Jump)
  08060CB8  FF2F              CMP     R7, #0xFF
  08060CBA  00D0              BEQ     locret_8060CBE  ; XREF OUT: 0x08060CBE:locret_8060CBE
loc_8060CBC:
  ; XREF IN: 0x08060CB6(Code_Near_Jump)
  08060CBC  7770              STRB    R7, [R6,#1]
locret_8060CBE:
  ; XREF IN: 0x08060CBA(Code_Near_Jump)
  08060CBE  F1BD              POP     {R0,R4-R7,PC}
