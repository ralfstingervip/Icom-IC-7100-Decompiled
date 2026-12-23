; ============================================================================
; Function: sub_8060B3A
; Address:  0x08060B3A - 0x08060B74 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0x080608C0 (sub_8060814) [Code_Near_Jump]
; Callees (2):
;   -> 0x080608E0 (sub_80608E0) [Code_Near_Call]
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060B3A:
  ; XREF IN: 0x080608C0(Code_Near_Jump)
  08060B3A  70B5              PUSH    {R4-R6,LR}
  08060B3C  0446              MOV     R4, R0
  08060B3E  0D46              MOV     R5, R1
  08060B40  1E46              MOV     R6, R3
  08060B42  3246              MOV     R2, R6
  08060B44  FFF7CCFE          BL      sub_80608E0  ; XREF OUT: 0x080608E0:sub_80608E0
  08060B48  7078              LDRB    R0, [R6,#1]
  08060B4A  FF28              CMP     R0, #0xFF
  08060B4C  11D1              BNE     locret_8060B72  ; XREF OUT: 0x08060B72:locret_8060B72
  08060B4E  1848              LDR     R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060B50  90F89D00          LDRB.W  R0, [R0,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08060B54  0028              CMP     R0, #0
  08060B56  07BF              ITTEE EQ
  08060B58  0223              MOVEQ   R3, #2
  08060B5A  0FF29842          ADREQ.W R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  08060B5E  0223              MOVNE   R3, #2
  08060B60  0FF27C52          ADRNE.W R2, unk_80610E0  ; XREF OUT: 0x080610E0:unk_80610E0
  08060B64  2946              MOV     R1, R5
  08060B66  2046              MOV     R0, R4
  08060B68  00F0E4F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060B6C  FF28              CMP     R0, #0xFF
  08060B6E  18BF              IT NE
  08060B70  7070              STRBNE  R0, [R6,#1]
locret_8060B72:
  ; XREF IN: 0x08060B4C(Code_Near_Jump)
  08060B72  70BD              POP     {R4-R6,PC}
