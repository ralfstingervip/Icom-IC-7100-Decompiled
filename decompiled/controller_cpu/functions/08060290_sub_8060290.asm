; ============================================================================
; Function: sub_8060290
; Address:  0x08060290 - 0x080602AA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFD8 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060290:
  ; XREF IN: 0x0805FFD8(Code_Near_Call)
  08060290  10B5              PUSH    {R4,LR}
  08060292  1C46              MOV     R4, R3
  08060294  0B22              MOVS    R2, #0xB
  08060296  2270              STRB    R2, [R4]
  08060298  0923              MOVS    R3, #9
  0806029A  DFF83829          LDR.W   R2, =unk_8066908  ; XREF OUT: 0x08060BD4:off_8060BD4, 0x08066908:unk_8066908
  0806029E  00F049FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080602A2  FF28              CMP     R0, #0xFF
  080602A4  18BF              IT NE
  080602A6  6070              STRBNE  R0, [R4,#1]
  080602A8  10BD              POP     {R4,PC}
