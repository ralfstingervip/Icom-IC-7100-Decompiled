; ============================================================================
; Function: sub_8060C04
; Address:  0x08060C04 - 0x08060C28 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080608D0 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060C04:
  ; XREF IN: 0x080608D0(Code_Near_Jump)
  08060C04  70B5              PUSH    {R4-R6,LR}
  08060C06  0446              MOV     R4, R0
  08060C08  0D46              MOV     R5, R1
  08060C0A  1E46              MOV     R6, R3
  08060C0C  0223              MOVS    R3, #2
  08060C0E  0FF2E432          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060C12  00F08FF8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060C16  FF28              CMP     R0, #0xFF
  08060C18  01D0              BEQ     loc_8060C1E  ; XREF OUT: 0x08060C1E:loc_8060C1E
  08060C1A  7070              STRB    R0, [R6,#1]
  08060C1C  70BD              POP     {R4-R6,PC}
loc_8060C1E:
  ; XREF IN: 0x08060C18(Code_Near_Jump)
  08060C1E  7078              LDRB    R0, [R6,#1]
  08060C20  FF28              CMP     R0, #0xFF
  08060C22  00D1              BNE     locret_8060C26  ; XREF OUT: 0x08060C26:locret_8060C26
  08060C24  E1E6              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060C26:
  ; XREF IN: 0x08060C22(Code_Near_Jump)
  08060C26  70BD              POP     {R4-R6,PC}
