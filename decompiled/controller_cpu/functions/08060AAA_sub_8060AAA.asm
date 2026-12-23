; ============================================================================
; Function: sub_8060AAA
; Address:  0x08060AAA - 0x08060AF2 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0x080608B0 (sub_8060814) [Code_Near_Jump]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060AAA:
  ; XREF IN: 0x080608B0(Code_Near_Jump)
  08060AAA  70B5              PUSH    {R4-R6,LR}
  08060AAC  0446              MOV     R4, R0
  08060AAE  0D46              MOV     R5, R1
  08060AB0  1E46              MOV     R6, R3
  08060AB2  3F48              LDR     R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060AB4  817A              LDRB    R1, [R0,#(byte_2000104E - 0x20001044)]  ; XREF OUT: 0x2000104E:byte_2000104E
  08060AB6  0229              CMP     R1, #2
  08060AB8  07D1              BNE     loc_8060ACA  ; XREF OUT: 0x08060ACA:loc_8060ACA
  08060ABA  90F83600          LDRB.W  R0, [R0,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  08060ABE  0006              LSLS    R0, R0, #0x18
  08060AC0  5CBF              ITT PL
  08060AC2  0223              MOVPL   R3, #2
  08060AC4  0FF20062          ADRPL.W R2, unk_80610C8  ; XREF OUT: 0x080610C8:unk_80610C8
  08060AC8  02D5              BPL     loc_8060AD0  ; XREF OUT: 0x08060AD0:loc_8060AD0
loc_8060ACA:
  ; XREF IN: 0x08060AB8(Code_Near_Jump)
  08060ACA  0223              MOVS    R3, #2
  08060ACC  0FF2EC52          ADR.W   R2, unk_80610BC  ; XREF OUT: 0x080610BC:unk_80610BC
loc_8060AD0:
  ; XREF IN: 0x08060AC8(Code_Near_Jump)
  08060AD0  2946              MOV     R1, R5
  08060AD2  2046              MOV     R0, R4
  08060AD4  00F02EF9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060AD8  FF28              CMP     R0, #0xFF
  08060ADA  06D1              BNE     loc_8060AEA  ; XREF OUT: 0x08060AEA:loc_8060AEA
  08060ADC  0223              MOVS    R3, #2
  08060ADE  0FF2F452          ADR.W   R2, unk_80610D4  ; XREF OUT: 0x080610D4:unk_80610D4
  08060AE2  2946              MOV     R1, R5
  08060AE4  2046              MOV     R0, R4
  08060AE6  00F025F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_8060AEA:
  ; XREF IN: 0x08060ADA(Code_Near_Jump)
  08060AEA  FF28              CMP     R0, #0xFF
  08060AEC  18BF              IT NE
  08060AEE  7070              STRBNE  R0, [R6,#1]
  08060AF0  70BD              POP     {R4-R6,PC}
