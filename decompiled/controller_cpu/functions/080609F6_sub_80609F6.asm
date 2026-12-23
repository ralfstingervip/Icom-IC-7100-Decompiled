; ============================================================================
; Function: sub_80609F6
; Address:  0x080609F6 - 0x08060A1A (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x0806085E (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_80609F6:
  ; XREF IN: 0x0806085E(Code_Near_Jump)
  080609F6  70B5              PUSH    {R4-R6,LR}
  080609F8  0446              MOV     R4, R0
  080609FA  0D46              MOV     R5, R1
  080609FC  1E46              MOV     R6, R3
  080609FE  0223              MOVS    R3, #2
  08060A00  0FF2F052          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060A04  00F096F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060A08  FF28              CMP     R0, #0xFF
  08060A0A  01D0              BEQ     loc_8060A10  ; XREF OUT: 0x08060A10:loc_8060A10
  08060A0C  7070              STRB    R0, [R6,#1]
  08060A0E  70BD              POP     {R4-R6,PC}
loc_8060A10:
  ; XREF IN: 0x08060A0A(Code_Near_Jump)
  08060A10  7078              LDRB    R0, [R6,#1]
  08060A12  FF28              CMP     R0, #0xFF
  08060A14  00D1              BNE     locret_8060A18  ; XREF OUT: 0x08060A18:locret_8060A18
  08060A16  E8E7              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060A18:
  ; XREF IN: 0x08060A14(Code_Near_Jump)
  08060A18  70BD              POP     {R4-R6,PC}
