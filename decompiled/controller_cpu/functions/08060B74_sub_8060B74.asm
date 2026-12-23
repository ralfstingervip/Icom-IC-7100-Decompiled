; ============================================================================
; Function: sub_8060B74
; Address:  0x08060B74 - 0x08060BAE (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0x080608C8 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x080608E0 (sub_80608E0) [Code_Near_Call]
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060B74:
  ; XREF IN: 0x080608C8(Code_Near_Jump)
  08060B74  70B5              PUSH    {R4-R6,LR}
  08060B76  0446              MOV     R4, R0
  08060B78  0D46              MOV     R5, R1
  08060B7A  1E46              MOV     R6, R3
  08060B7C  3246              MOV     R2, R6
  08060B7E  FFF7AFFE          BL      sub_80608E0  ; XREF OUT: 0x080608E0:sub_80608E0
  08060B82  7078              LDRB    R0, [R6,#1]
  08060B84  FF28              CMP     R0, #0xFF
  08060B86  11D1              BNE     locret_8060BAC  ; XREF OUT: 0x08060BAC:locret_8060BAC
  08060B88  0948              LDR     R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060B8A  90F89D00          LDRB.W  R0, [R0,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08060B8E  0128              CMP     R0, #1
  08060B90  07BF              ITTEE EQ
  08060B92  0223              MOVEQ   R3, #2
  08060B94  0FF25452          ADREQ.W R2, unk_80610EC  ; XREF OUT: 0x080610EC:unk_80610EC
  08060B98  0223              MOVNE   R3, #2
  08060B9A  0FF25C52          ADRNE.W R2, unk_80610F8  ; XREF OUT: 0x080610F8:unk_80610F8
  08060B9E  2946              MOV     R1, R5
  08060BA0  2046              MOV     R0, R4
  08060BA2  00F0C7F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060BA6  FF28              CMP     R0, #0xFF
  08060BA8  18BF              IT NE
  08060BAA  7070              STRBNE  R0, [R6,#1]
locret_8060BAC:
  ; XREF IN: 0x08060B86(Code_Near_Jump)
  08060BAC  70BD              POP     {R4-R6,PC}
