; ============================================================================
; Function: sub_8060AF2
; Address:  0x08060AF2 - 0x08060B16 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080608A8 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060AF2:
  ; XREF IN: 0x080608A8(Code_Near_Jump)
  08060AF2  70B5              PUSH    {R4-R6,LR}
  08060AF4  0446              MOV     R4, R0
  08060AF6  0D46              MOV     R5, R1
  08060AF8  1E46              MOV     R6, R3
  08060AFA  0223              MOVS    R3, #2
  08060AFC  0FF2F442          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060B00  00F018F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060B04  FF28              CMP     R0, #0xFF
  08060B06  01D0              BEQ     loc_8060B0C  ; XREF OUT: 0x08060B0C:loc_8060B0C
  08060B08  7070              STRB    R0, [R6,#1]
  08060B0A  70BD              POP     {R4-R6,PC}
loc_8060B0C:
  ; XREF IN: 0x08060B06(Code_Near_Jump)
  08060B0C  7078              LDRB    R0, [R6,#1]
  08060B0E  FF28              CMP     R0, #0xFF
  08060B10  00D1              BNE     locret_8060B14  ; XREF OUT: 0x08060B14:locret_8060B14
  08060B12  6AE7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060B14:
  ; XREF IN: 0x08060B10(Code_Near_Jump)
  08060B14  70BD              POP     {R4-R6,PC}
