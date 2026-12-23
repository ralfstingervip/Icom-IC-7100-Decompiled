; ============================================================================
; Function: sub_8060208
; Address:  0x08060208 - 0x0806025C (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFAE (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060208:
  ; XREF IN: 0x0805FFAE(Code_Near_Call)
  08060208  70B5              PUSH    {R4-R6,LR}
  0806020A  0446              MOV     R4, R0
  0806020C  0D46              MOV     R5, R1
  0806020E  1E46              MOV     R6, R3
  08060210  1078              LDRB    R0, [R2]
  08060212  3070              STRB    R0, [R6]
  08060214  DFF89809          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060218  90F82E10          LDRB.W  R1, [R0,#(byte_20001072 - 0x20001044)]  ; XREF OUT: 0x20001072:byte_20001072
  0806021C  51B1              CBZ     R1, loc_8060234  ; XREF OUT: 0x08060234:loc_8060234
  0806021E  90F82F00          LDRB.W  R0, [R0,#(byte_20001073 - 0x20001044)]  ; XREF OUT: 0x20001073:byte_20001073
  08060222  0028              CMP     R0, #0
  08060224  07BF              ITTEE EQ
  08060226  0523              MOVEQ   R3, #5
  08060228  DFF89029          LDREQ.W R2, =unk_80668B0  ; XREF OUT: 0x08060BBC:off_8060BBC, 0x080668B0:unk_80668B0
  0806022C  0923              MOVNE   R3, #9
  0806022E  DFF89029          LDRNE.W R2, =unk_8066880  ; XREF OUT: 0x08060BC0:off_8060BC0, 0x08066880:unk_8066880
  08060232  02E0              B       loc_806023A  ; XREF OUT: 0x0806023A:loc_806023A
loc_8060234:
  ; XREF IN: 0x0806021C(Code_Near_Jump)
  08060234  0223              MOVS    R3, #2
  08060236  DFF88C29          LDR.W   R2, =unk_80668CC  ; XREF OUT: 0x08060BC4:off_8060BC4, 0x080668CC:unk_80668CC
loc_806023A:
  ; XREF IN: 0x08060232(Code_Near_Jump)
  0806023A  2946              MOV     R1, R5
  0806023C  2046              MOV     R0, R4
  0806023E  00F079FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060242  FF28              CMP     R0, #0xFF
  08060244  06D1              BNE     loc_8060254  ; XREF OUT: 0x08060254:loc_8060254
  08060246  0423              MOVS    R3, #4
  08060248  DFF87C29          LDR.W   R2, =unk_80668D8  ; XREF OUT: 0x08060BC8:off_8060BC8, 0x080668D8:unk_80668D8
  0806024C  2946              MOV     R1, R5
  0806024E  2046              MOV     R0, R4
  08060250  00F070FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_8060254:
  ; XREF IN: 0x08060244(Code_Near_Jump)
  08060254  FF28              CMP     R0, #0xFF
  08060256  18BF              IT NE
  08060258  7070              STRBNE  R0, [R6,#1]
  0806025A  70BD              POP     {R4-R6,PC}
