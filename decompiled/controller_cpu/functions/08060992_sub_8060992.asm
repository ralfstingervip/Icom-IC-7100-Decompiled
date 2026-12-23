; ============================================================================
; Function: sub_8060992
; Address:  0x08060992 - 0x080609C6 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0x08060846 (sub_8060814) [Code_Near_Jump]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060992:
  ; XREF IN: 0x08060846(Code_Near_Jump)
  08060992  70B5              PUSH    {R4-R6,LR}
  08060994  0446              MOV     R4, R0
  08060996  0D46              MOV     R5, R1
  08060998  1E46              MOV     R6, R3
  0806099A  0923              MOVS    R3, #9
  0806099C  0FF2B862          ADR.W   R2, unk_8061058  ; XREF OUT: 0x08061058:unk_8061058
  080609A0  00F0C8F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080609A4  FF28              CMP     R0, #0xFF
  080609A6  0AD1              BNE     loc_80609BE  ; XREF OUT: 0x080609BE:loc_80609BE
  080609A8  8148              LDR     R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  080609AA  90F8B200          LDRB.W  R0, [R0,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080609AE  48B1              CBZ     R0, locret_80609C4  ; XREF OUT: 0x080609C4:locret_80609C4
  080609B0  0223              MOVS    R3, #2
  080609B2  0FF2D462          ADR.W   R2, unk_8061088  ; XREF OUT: 0x08061088:unk_8061088
  080609B6  2946              MOV     R1, R5
  080609B8  2046              MOV     R0, R4
  080609BA  00F0BBF9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_80609BE:
  ; XREF IN: 0x080609A6(Code_Near_Jump)
  080609BE  FF28              CMP     R0, #0xFF
  080609C0  18BF              IT NE
  080609C2  7070              STRBNE  R0, [R6,#1]
locret_80609C4:
  ; XREF IN: 0x080609AE(Code_Near_Jump)
  080609C4  70BD              POP     {R4-R6,PC}
