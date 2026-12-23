; ============================================================================
; Function: sub_8060956
; Address:  0x08060956 - 0x08060992 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0x0806083E (sub_8060814) [Code_Near_Jump]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060956:
  ; XREF IN: 0x0806083E(Code_Near_Jump)
  08060956  70B5              PUSH    {R4-R6,LR}
  08060958  0446              MOV     R4, R0
  0806095A  0D46              MOV     R5, R1
  0806095C  1E46              MOV     R6, R3
  0806095E  0423              MOVS    R3, #4
  08060960  0FF29C62          ADR.W   R2, unk_8061000  ; XREF OUT: 0x08061000:unk_8061000
  08060964  00F0E6F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060968  FF28              CMP     R0, #0xFF
  0806096A  0ED1              BNE     loc_806098A  ; XREF OUT: 0x0806098A:loc_806098A
  0806096C  9048              LDR     R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  0806096E  90F8B200          LDRB.W  R0, [R0,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08060972  0028              CMP     R0, #0
  08060974  07BF              ITTEE EQ
  08060976  0A23              MOVEQ   R3, #0xA
  08060978  0FF29862          ADREQ.W R2, unk_8061014  ; XREF OUT: 0x08061014:unk_8061014
  0806097C  0323              MOVNE   R3, #3
  0806097E  0FF2C862          ADRNE.W R2, unk_8061048  ; XREF OUT: 0x08061048:unk_8061048
  08060982  2946              MOV     R1, R5
  08060984  2046              MOV     R0, R4
  08060986  00F0D5F9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_806098A:
  ; XREF IN: 0x0806096A(Code_Near_Jump)
  0806098A  FF28              CMP     R0, #0xFF
  0806098C  18BF              IT NE
  0806098E  7070              STRBNE  R0, [R6,#1]
  08060990  70BD              POP     {R4-R6,PC}
