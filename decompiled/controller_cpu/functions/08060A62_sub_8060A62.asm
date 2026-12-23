; ============================================================================
; Function: sub_8060A62
; Address:  0x08060A62 - 0x08060A86 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x08060886 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060A62:
  ; XREF IN: 0x08060886(Code_Near_Jump)
  08060A62  70B5              PUSH    {R4-R6,LR}
  08060A64  0446              MOV     R4, R0
  08060A66  0D46              MOV     R5, R1
  08060A68  1E46              MOV     R6, R3
  08060A6A  0223              MOVS    R3, #2
  08060A6C  0FF28452          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060A70  00F060F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060A74  FF28              CMP     R0, #0xFF
  08060A76  01D0              BEQ     loc_8060A7C  ; XREF OUT: 0x08060A7C:loc_8060A7C
  08060A78  7070              STRB    R0, [R6,#1]
  08060A7A  70BD              POP     {R4-R6,PC}
loc_8060A7C:
  ; XREF IN: 0x08060A76(Code_Near_Jump)
  08060A7C  7078              LDRB    R0, [R6,#1]
  08060A7E  FF28              CMP     R0, #0xFF
  08060A80  00D1              BNE     locret_8060A84  ; XREF OUT: 0x08060A84:locret_8060A84
  08060A82  B2E7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060A84:
  ; XREF IN: 0x08060A80(Code_Near_Jump)
  08060A84  70BD              POP     {R4-R6,PC}
