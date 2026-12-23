; ============================================================================
; Function: sub_80605F2
; Address:  0x080605F2 - 0x0806060C (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0806008E (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80605F2:
  ; XREF IN: 0x0806008E(Code_Near_Call)
  080605F2  10B5              PUSH    {R4,LR}
  080605F4  1C46              MOV     R4, R3
  080605F6  1422              MOVS    R2, #0x14
  080605F8  2270              STRB    R2, [R4]
  080605FA  0523              MOVS    R3, #5
  080605FC  0FF6C002          ADR.W   R2, unk_8060EC0  ; XREF OUT: 0x08060EC0:unk_8060EC0
  08060600  00F098FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060604  FF28              CMP     R0, #0xFF
  08060606  18BF              IT NE
  08060608  6070              STRBNE  R0, [R4,#1]
  0806060A  10BD              POP     {R4,PC}
