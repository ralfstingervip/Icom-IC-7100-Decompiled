; ============================================================================
; Function: sub_80608E0
; Address:  0x080608E0 - 0x08060932 (size=82 bytes, chunks=1)
; Callers (4):
;   <- 0x0806084E (sub_8060814) [Code_Near_Jump]
;   <- 0x080609F4 (sub_80609C6) [Code_Near_Jump]
;   <- 0x08060B44 (sub_8060B3A) [Code_Near_Call]
;   <- 0x08060B7E (sub_8060B74) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80608E0:
  ; XREF IN: 0x0806084E(Code_Near_Jump), 0x080609F4(Code_Near_Jump), 0x08060B44(Code_Near_Call), 0x08060B7E(Code_Near_Call)
  080608E0  70B5              PUSH    {R4-R6,LR}
  080608E2  0446              MOV     R4, R0
  080608E4  0D46              MOV     R5, R1
  080608E6  1646              MOV     R6, R2
  080608E8  B148              LDR     R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  080608EA  90F89810          LDRB.W  R1, [R0,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  080608EE  69B9              CBNZ    R1, loc_806090C  ; XREF OUT: 0x0806090C:loc_806090C
  080608F0  90F8B200          LDRB.W  R0, [R0,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080608F4  80B9              CBNZ    R0, loc_8060918  ; XREF OUT: 0x08060918:loc_8060918
loc_80608F6:
  ; XREF IN: 0x0806090E(Code_Near_Jump), 0x08060916(Code_Near_Jump)
  080608F6  0623              MOVS    R3, #6
  080608F8  0FF2CC62          ADR.W   R2, unk_8060FC8  ; XREF OUT: 0x08060FC8:unk_8060FC8
loc_80608FC:
  ; XREF IN: 0x08060930(Code_Near_Jump)
  080608FC  2946              MOV     R1, R5
  080608FE  2046              MOV     R0, R4
  08060900  00F018FA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_8060904:
  ; XREF IN: 0x08060928(Code_Near_Jump)
  08060904  FF28              CMP     R0, #0xFF
  08060906  18BF              IT NE
  08060908  7070              STRBNE  R0, [R6,#1]
  0806090A  70BD              POP     {R4-R6,PC}
loc_806090C:
  ; XREF IN: 0x080608EE(Code_Near_Jump)
  0806090C  0329              CMP     R1, #3
  0806090E  F2D1              BNE     loc_80608F6  ; XREF OUT: 0x080608F6:loc_80608F6
  08060910  90F8BC00          LDRB.W  R0, [R0,#(byte_20001100 - 0x20001044)]  ; XREF OUT: 0x20001100:byte_20001100
  08060914  0028              CMP     R0, #0
  08060916  EED0              BEQ     loc_80608F6  ; XREF OUT: 0x080608F6:loc_80608F6
loc_8060918:
  ; XREF IN: 0x080608F4(Code_Near_Jump)
  08060918  0623              MOVS    R3, #6
  0806091A  0FF2AC62          ADR.W   R2, unk_8060FC8  ; XREF OUT: 0x08060FC8:unk_8060FC8
  0806091E  2946              MOV     R1, R5
  08060920  2046              MOV     R0, R4
  08060922  00F007FA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060926  FF28              CMP     R0, #0xFF
  08060928  ECD1              BNE     loc_8060904  ; XREF OUT: 0x08060904:loc_8060904
  0806092A  0223              MOVS    R3, #2
  0806092C  0FF2B862          ADR.W   R2, unk_8060FE8  ; XREF OUT: 0x08060FE8:unk_8060FE8
  08060930  E4E7              B       loc_80608FC  ; XREF OUT: 0x080608FC:loc_80608FC
