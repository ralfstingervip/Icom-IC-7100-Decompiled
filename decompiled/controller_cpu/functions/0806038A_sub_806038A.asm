; ============================================================================
; Function: sub_806038A
; Address:  0x0806038A - 0x080603A4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08060048 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_806038A:
  ; XREF IN: 0x08060048(Code_Near_Call)
  0806038A  10B5              PUSH    {R4,LR}
  0806038C  1C46              MOV     R4, R3
  0806038E  0E22              MOVS    R2, #0xE
  08060390  2270              STRB    R2, [R4]
  08060392  0923              MOVS    R3, #9
  08060394  DFF85028          LDR.W   R2, =unk_80669E8  ; XREF OUT: 0x08060BE8:off_8060BE8, 0x080669E8:unk_80669E8
  08060398  00F0CCFC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  0806039C  FF28              CMP     R0, #0xFF
  0806039E  18BF              IT NE
  080603A0  6070              STRBNE  R0, [R4,#1]
  080603A2  10BD              POP     {R4,PC}
