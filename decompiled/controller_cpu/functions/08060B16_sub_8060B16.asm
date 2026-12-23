; ============================================================================
; Function: sub_8060B16
; Address:  0x08060B16 - 0x08060B3A (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080608B8 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060B16:
  ; XREF IN: 0x080608B8(Code_Near_Jump)
  08060B16  70B5              PUSH    {R4-R6,LR}
  08060B18  0446              MOV     R4, R0
  08060B1A  0D46              MOV     R5, R1
  08060B1C  1E46              MOV     R6, R3
  08060B1E  0223              MOVS    R3, #2
  08060B20  0FF2D042          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060B24  00F006F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060B28  FF28              CMP     R0, #0xFF
  08060B2A  01D0              BEQ     loc_8060B30  ; XREF OUT: 0x08060B30:loc_8060B30
  08060B2C  7070              STRB    R0, [R6,#1]
  08060B2E  70BD              POP     {R4-R6,PC}
loc_8060B30:
  ; XREF IN: 0x08060B2A(Code_Near_Jump)
  08060B30  7078              LDRB    R0, [R6,#1]
  08060B32  FF28              CMP     R0, #0xFF
  08060B34  00D1              BNE     locret_8060B38  ; XREF OUT: 0x08060B38:locret_8060B38
  08060B36  58E7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060B38:
  ; XREF IN: 0x08060B34(Code_Near_Jump)
  08060B38  70BD              POP     {R4-R6,PC}
