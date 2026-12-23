; ============================================================================
; Function: sub_806060C
; Address:  0x0806060C - 0x08060630 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x0806009C (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_806060C:
  ; XREF IN: 0x0806009C(Code_Near_Call)
  0806060C  10B5              PUSH    {R4,LR}
  0806060E  1C46              MOV     R4, R3
  08060610  1722              MOVS    R2, #0x17
  08060612  2270              STRB    R2, [R4]
  08060614  DFF89825          LDR.W   R2, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060618  92F82920          LDRB.W  R2, [R2,#(byte_2000106D - 0x20001044)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0806061C  3AB9              CBNZ    R2, locret_806062E  ; XREF OUT: 0x0806062E:locret_806062E
  0806061E  0223              MOVS    R3, #2
  08060620  0FF6B802          ADR.W   R2, unk_8060EDC  ; XREF OUT: 0x08060EDC:unk_8060EDC
  08060624  00F086FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060628  FF28              CMP     R0, #0xFF
  0806062A  18BF              IT NE
  0806062C  6070              STRBNE  R0, [R4,#1]
locret_806062E:
  ; XREF IN: 0x0806061C(Code_Near_Jump)
  0806062E  10BD              POP     {R4,PC}
