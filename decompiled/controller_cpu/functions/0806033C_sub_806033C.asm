; ============================================================================
; Function: sub_806033C
; Address:  0x0806033C - 0x08060356 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0806001E (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_806033C:
  ; XREF IN: 0x0806001E(Code_Near_Call)
  0806033C  10B5              PUSH    {R4,LR}
  0806033E  1C46              MOV     R4, R3
  08060340  1122              MOVS    R2, #0x11
  08060342  2270              STRB    R2, [R4]
  08060344  0923              MOVS    R3, #9
  08060346  DFF89C28          LDR.W   R2, =unk_80669B8  ; XREF OUT: 0x08060BE4:off_8060BE4, 0x080669B8:unk_80669B8
  0806034A  00F0F3FC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  0806034E  FF28              CMP     R0, #0xFF
  08060350  18BF              IT NE
  08060352  6070              STRBNE  R0, [R4,#1]
  08060354  10BD              POP     {R4,PC}
