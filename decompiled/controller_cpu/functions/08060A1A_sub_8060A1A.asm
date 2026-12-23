; ============================================================================
; Function: sub_8060A1A
; Address:  0x08060A1A - 0x08060A3E (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x08060876 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060A1A:
  ; XREF IN: 0x08060876(Code_Near_Jump)
  08060A1A  70B5              PUSH    {R4-R6,LR}
  08060A1C  0446              MOV     R4, R0
  08060A1E  0D46              MOV     R5, R1
  08060A20  1E46              MOV     R6, R3
  08060A22  0223              MOVS    R3, #2
  08060A24  0FF2CC52          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060A28  00F084F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060A2C  FF28              CMP     R0, #0xFF
  08060A2E  01D0              BEQ     loc_8060A34  ; XREF OUT: 0x08060A34:loc_8060A34
  08060A30  7070              STRB    R0, [R6,#1]
  08060A32  70BD              POP     {R4-R6,PC}
loc_8060A34:
  ; XREF IN: 0x08060A2E(Code_Near_Jump)
  08060A34  7078              LDRB    R0, [R6,#1]
  08060A36  FF28              CMP     R0, #0xFF
  08060A38  00D1              BNE     locret_8060A3C  ; XREF OUT: 0x08060A3C:locret_8060A3C
  08060A3A  D6E7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060A3C:
  ; XREF IN: 0x08060A38(Code_Near_Jump)
  08060A3C  70BD              POP     {R4-R6,PC}
