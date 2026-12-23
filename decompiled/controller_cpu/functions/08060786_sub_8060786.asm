; ============================================================================
; Function: sub_8060786
; Address:  0x08060786 - 0x08060812 (size=140 bytes, chunks=1)
; Callers (1):
;   <- 0x080601CC (sub_8060180) [Code_Near_Jump]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060786:
  ; XREF IN: 0x080601CC(Code_Near_Jump)
  08060786  F8B5              PUSH    {R3-R7,LR}
  08060788  0446              MOV     R4, R0
  0806078A  0D46              MOV     R5, R1
  0806078C  1E46              MOV     R6, R3
  0806078E  0423              MOVS    R3, #4
  08060790  0FF26462          ADR.W   R2, unk_8060DF8  ; XREF OUT: 0x08060DF8:unk_8060DF8
  08060794  00F0CEFA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060798  FF28              CMP     R0, #0xFF
  0806079A  36D1              BNE     loc_806080A  ; XREF OUT: 0x0806080A:loc_806080A
  0806079C  DFF81074          LDR.W   R7, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  080607A0  97F83600          LDRB.W  R0, [R7,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  080607A4  0006              LSLS    R0, R0, #0x18
  080607A6  17D4              BMI     loc_80607D8  ; XREF OUT: 0x080607D8:loc_80607D8
  080607A8  0523              MOVS    R3, #5
  080607AA  0FF26062          ADR.W   R2, unk_8060E0C  ; XREF OUT: 0x08060E0C:unk_8060E0C
  080607AE  2946              MOV     R1, R5
  080607B0  2046              MOV     R0, R4
  080607B2  00F0BFFA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080607B6  FF28              CMP     R0, #0xFF
  080607B8  27D1              BNE     loc_806080A  ; XREF OUT: 0x0806080A:loc_806080A
  080607BA  97F89800          LDRB.W  R0, [R7,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  080607BE  0A28              CMP     R0, #0xA
  080607C0  26D0              BEQ     locret_8060810  ; XREF OUT: 0x08060810:locret_8060810
  080607C2  0028              CMP     R0, #0
  080607C4  18BF              IT NE
  080607C6  0328              CMPNE   R0, #3
  080607C8  07BF              ITTEE EQ
  080607CA  0223              MOVEQ   R3, #2
  080607CC  0FF25862          ADREQ.W R2, unk_8060E28  ; XREF OUT: 0x08060E28:unk_8060E28
  080607D0  0223              MOVNE   R3, #2
  080607D2  0FF26062          ADRNE.W R2, unk_8060E34  ; XREF OUT: 0x08060E34:unk_8060E34
  080607D6  14E0              B       loc_8060802  ; XREF OUT: 0x08060802:loc_8060802
loc_80607D8:
  ; XREF IN: 0x080607A6(Code_Near_Jump)
  080607D8  0723              MOVS    R3, #7
  080607DA  0FF26462          ADR.W   R2, unk_8060E40  ; XREF OUT: 0x08060E40:unk_8060E40
  080607DE  2946              MOV     R1, R5
  080607E0  2046              MOV     R0, R4
  080607E2  00F0A7FA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080607E6  FF28              CMP     R0, #0xFF
  080607E8  0FD1              BNE     loc_806080A  ; XREF OUT: 0x0806080A:loc_806080A
  080607EA  97F89800          LDRB.W  R0, [R7,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  080607EE  0A28              CMP     R0, #0xA
  080607F0  0ED0              BEQ     locret_8060810  ; XREF OUT: 0x08060810:locret_8060810
  080607F2  0028              CMP     R0, #0
  080607F4  19BF              ITTEE NE
  080607F6  0223              MOVNE   R3, #2
  080607F8  0FF27462          ADRNE.W R2, unk_8060E70  ; XREF OUT: 0x08060E70:unk_8060E70
  080607FC  0223              MOVEQ   R3, #2
  080607FE  0FF26462          ADREQ.W R2, unk_8060E64  ; XREF OUT: 0x08060E64:unk_8060E64
loc_8060802:
  ; XREF IN: 0x080607D6(Code_Near_Jump)
  08060802  2946              MOV     R1, R5
  08060804  2046              MOV     R0, R4
  08060806  00F095FA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_806080A:
  ; XREF IN: 0x0806079A(Code_Near_Jump), 0x080607B8(Code_Near_Jump), 0x080607E8(Code_Near_Jump)
  0806080A  FF28              CMP     R0, #0xFF
  0806080C  18BF              IT NE
  0806080E  7070              STRBNE  R0, [R6,#1]
locret_8060810:
  ; XREF IN: 0x080607C0(Code_Near_Jump), 0x080607F0(Code_Near_Jump)
  08060810  F1BD              POP     {R0,R4-R7,PC}
