; ============================================================================
; Function: sub_8060932
; Address:  0x08060932 - 0x08060956 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x08060856 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080609EA (sub_80609C6) [Code_Near_Jump]
; ============================================================================

sub_8060932:
  ; XREF IN: 0x08060856(Code_Near_Jump)
  08060932  70B5              PUSH    {R4-R6,LR}
  08060934  0446              MOV     R4, R0
  08060936  0D46              MOV     R5, R1
  08060938  1E46              MOV     R6, R3
  0806093A  0223              MOVS    R3, #2
  0806093C  0FF2B462          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060940  00F0F8F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060944  FF28              CMP     R0, #0xFF
  08060946  01D0              BEQ     loc_806094C  ; XREF OUT: 0x0806094C:loc_806094C
  08060948  7070              STRB    R0, [R6,#1]
  0806094A  70BD              POP     {R4-R6,PC}
loc_806094C:
  ; XREF IN: 0x08060946(Code_Near_Jump)
  0806094C  7078              LDRB    R0, [R6,#1]
  0806094E  FF28              CMP     R0, #0xFF
  08060950  00D1              BNE     locret_8060954  ; XREF OUT: 0x08060954:locret_8060954
  08060952  4AE0              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_8060954:
  ; XREF IN: 0x08060950(Code_Near_Jump)
  08060954  70BD              POP     {R4-R6,PC}
