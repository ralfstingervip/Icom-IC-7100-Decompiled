; ============================================================================
; Function: sub_8060A3E
; Address:  0x08060A3E - 0x08060A62 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x0806087E (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060A3E:
  ; XREF IN: 0x0806087E(Code_Near_Jump)
  08060A3E  70B5              PUSH    {R4-R6,LR}
  08060A40  0446              MOV     R4, R0
  08060A42  0D46              MOV     R5, R1
  08060A44  1E46              MOV     R6, R3
  08060A46  0223              MOVS    R3, #2
  08060A48  0FF2A852          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060A4C  00F072F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060A50  FF28              CMP     R0, #0xFF
  08060A52  01D0              BEQ     loc_8060A58  ; XREF OUT: 0x08060A58:loc_8060A58
  08060A54  7070              STRB    R0, [R6,#1]
  08060A56  70BD              POP     {R4-R6,PC}
loc_8060A58:
  ; XREF IN: 0x08060A52(Code_Near_Jump)
  08060A58  7078              LDRB    R0, [R6,#1]
  08060A5A  FF28              CMP     R0, #0xFF
  08060A5C  00D1              BNE     locret_8060A60  ; XREF OUT: 0x08060A60:locret_8060A60
  08060A5E  C4E7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060A60:
  ; XREF IN: 0x08060A5C(Code_Near_Jump)
  08060A60  70BD              POP     {R4-R6,PC}
