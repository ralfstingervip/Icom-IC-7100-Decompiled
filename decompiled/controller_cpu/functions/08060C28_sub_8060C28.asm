; ============================================================================
; Function: sub_8060C28
; Address:  0x08060C28 - 0x08060C4C (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080608D8 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060C28:
  ; XREF IN: 0x080608D8(Code_Near_Jump)
  08060C28  70B5              PUSH    {R4-R6,LR}
  08060C2A  0446              MOV     R4, R0
  08060C2C  0D46              MOV     R5, R1
  08060C2E  1E46              MOV     R6, R3
  08060C30  0223              MOVS    R3, #2
  08060C32  0FF2C032          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060C36  00F07DF8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060C3A  FF28              CMP     R0, #0xFF
  08060C3C  01D0              BEQ     loc_8060C42  ; XREF OUT: 0x08060C42:loc_8060C42
  08060C3E  7070              STRB    R0, [R6,#1]
  08060C40  70BD              POP     {R4-R6,PC}
loc_8060C42:
  ; XREF IN: 0x08060C3C(Code_Near_Jump)
  08060C42  7078              LDRB    R0, [R6,#1]
  08060C44  FF28              CMP     R0, #0xFF
  08060C46  00D1              BNE     locret_8060C4A  ; XREF OUT: 0x08060C4A:locret_8060C4A
  08060C48  CFE6              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060C4A:
  ; XREF IN: 0x08060C46(Code_Near_Jump)
  08060C4A  70BD              POP     {R4-R6,PC}
