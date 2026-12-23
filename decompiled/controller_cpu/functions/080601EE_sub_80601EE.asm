; ============================================================================
; Function: sub_80601EE
; Address:  0x080601EE - 0x08060208 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFA0 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80601EE:
  ; XREF IN: 0x0805FFA0(Code_Near_Call)
  080601EE  10B5              PUSH    {R4,LR}
  080601F0  1C46              MOV     R4, R3
  080601F2  0422              MOVS    R2, #4
  080601F4  2270              STRB    R2, [R4]
  080601F6  1023              MOVS    R3, #0x10
  080601F8  DFF8BC29          LDR.W   R2, =unk_8066830  ; XREF OUT: 0x08060BB8:off_8060BB8, 0x08066830:unk_8066830
  080601FC  00F09AFD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060200  FF28              CMP     R0, #0xFF
  08060202  18BF              IT NE
  08060204  6070              STRBNE  R0, [R4,#1]
  08060206  10BD              POP     {R4,PC}
