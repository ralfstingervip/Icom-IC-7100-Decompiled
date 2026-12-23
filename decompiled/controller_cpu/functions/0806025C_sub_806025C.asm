; ============================================================================
; Function: sub_806025C
; Address:  0x0806025C - 0x08060276 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFBC (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_806025C:
  ; XREF IN: 0x0805FFBC(Code_Near_Call)
  0806025C  10B5              PUSH    {R4,LR}
  0806025E  1C46              MOV     R4, R3
  08060260  0722              MOVS    R2, #7
  08060262  2270              STRB    R2, [R4]
  08060264  0823              MOVS    R3, #8
  08060266  DFF86429          LDR.W   R2, =0x8060E7C  ; XREF OUT: 0x08060BCC:dword_8060BCC
  0806026A  00F063FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  0806026E  FF28              CMP     R0, #0xFF
  08060270  18BF              IT NE
  08060272  6070              STRBNE  R0, [R4,#1]
  08060274  10BD              POP     {R4,PC}
