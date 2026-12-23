; ============================================================================
; Function: sub_8060CD6
; Address:  0x08060CD6 - 0x08060D08 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FEB8 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060CD6:
  ; XREF IN: 0x0805FEB8(Code_Near_Call)
  08060CD6  70B5              PUSH    {R4-R6,LR}
  08060CD8  0446              MOV     R4, R0
  08060CDA  0D46              MOV     R5, R1
  08060CDC  1646              MOV     R6, R2
  08060CDE  0223              MOVS    R3, #2
  08060CE0  0FF2A052          ADR.W   R2, unk_8061284  ; XREF OUT: 0x08061284:unk_8061284
  08060CE4  00F026F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060CE8  FF28              CMP     R0, #0xFF
  08060CEA  09D1              BNE     loc_8060D00  ; XREF OUT: 0x08060D00:loc_8060D00
  08060CEC  3078              LDRB    R0, [R6]
  08060CEE  0328              CMP     R0, #3
  08060CF0  09D1              BNE     locret_8060D06  ; XREF OUT: 0x08060D06:locret_8060D06
  08060CF2  0223              MOVS    R3, #2
  08060CF4  0FF29852          ADR.W   R2, unk_8061290  ; XREF OUT: 0x08061290:unk_8061290
  08060CF8  2946              MOV     R1, R5
  08060CFA  2046              MOV     R0, R4
  08060CFC  00F01AF8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_8060D00:
  ; XREF IN: 0x08060CEA(Code_Near_Jump)
  08060D00  FF28              CMP     R0, #0xFF
  08060D02  18BF              IT NE
  08060D04  7070              STRBNE  R0, [R6,#1]
locret_8060D06:
  ; XREF IN: 0x08060CF0(Code_Near_Jump)
  08060D06  70BD              POP     {R4-R6,PC}
