; ============================================================================
; Function: sub_8060A86
; Address:  0x08060A86 - 0x08060AAA (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080608A0 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060A86:
  ; XREF IN: 0x080608A0(Code_Near_Jump)
  08060A86  70B5              PUSH    {R4-R6,LR}
  08060A88  0446              MOV     R4, R0
  08060A8A  0D46              MOV     R5, R1
  08060A8C  1E46              MOV     R6, R3
  08060A8E  0223              MOVS    R3, #2
  08060A90  0FF26052          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060A94  00F04EF9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060A98  FF28              CMP     R0, #0xFF
  08060A9A  01D0              BEQ     loc_8060AA0  ; XREF OUT: 0x08060AA0:loc_8060AA0
  08060A9C  7070              STRB    R0, [R6,#1]
  08060A9E  70BD              POP     {R4-R6,PC}
loc_8060AA0:
  ; XREF IN: 0x08060A9A(Code_Near_Jump)
  08060AA0  7078              LDRB    R0, [R6,#1]
  08060AA2  FF28              CMP     R0, #0xFF
  08060AA4  00D1              BNE     locret_8060AA8  ; XREF OUT: 0x08060AA8:locret_8060AA8
  08060AA6  A0E7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060AA8:
  ; XREF IN: 0x08060AA4(Code_Near_Jump)
  08060AA8  70BD              POP     {R4-R6,PC}
