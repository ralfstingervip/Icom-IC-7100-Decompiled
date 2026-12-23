; ============================================================================
; Function: sub_8060710
; Address:  0x08060710 - 0x08060786 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0x0806017A (sub_806011C) [Code_Near_Jump]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060710:
  ; XREF IN: 0x0806017A(Code_Near_Jump)
  08060710  F8B5              PUSH    {R3-R7,LR}
  08060712  0446              MOV     R4, R0
  08060714  0D46              MOV     R5, R1
  08060716  1E46              MOV     R6, R3
  08060718  0523              MOVS    R3, #5
  0806071A  0FF27862          ADR.W   R2, unk_8060D94  ; XREF OUT: 0x08060D94:unk_8060D94
  0806071E  00F009FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060722  FF28              CMP     R0, #0xFF
  08060724  2BD1              BNE     loc_806077E  ; XREF OUT: 0x0806077E:loc_806077E
  08060726  DFF88874          LDR.W   R7, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  0806072A  97F86000          LDRB.W  R0, [R7,#(byte_200010A4 - 0x20001044)]  ; XREF OUT: 0x200010A4:byte_200010A4
  0806072E  A0B9              CBNZ    R0, loc_806075A  ; XREF OUT: 0x0806075A:loc_806075A
  08060730  97F83A00          LDRB.W  R0, [R7,#(byte_2000107E - 0x20001044)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08060734  C007              LSLS    R0, R0, #0x1F
  08060736  07D4              BMI     loc_8060748  ; XREF OUT: 0x08060748:loc_8060748
  08060738  97F89D00          LDRB.W  R0, [R7,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  0806073C  0228              CMP     R0, #2
  0806073E  1CBF              ITT NE
  08060740  0423              MOVNE   R3, #4
  08060742  0FF26C62          ADRNE.W R2, unk_8060DB0  ; XREF OUT: 0x08060DB0:unk_8060DB0
  08060746  02D1              BNE     loc_806074E  ; XREF OUT: 0x0806074E:loc_806074E
loc_8060748:
  ; XREF IN: 0x08060736(Code_Near_Jump)
  08060748  0423              MOVS    R3, #4
  0806074A  0FF27862          ADR.W   R2, unk_8060DC4  ; XREF OUT: 0x08060DC4:unk_8060DC4
loc_806074E:
  ; XREF IN: 0x08060746(Code_Near_Jump)
  0806074E  2946              MOV     R1, R5
  08060750  2046              MOV     R0, R4
  08060752  00F0EFFA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060756  FF28              CMP     R0, #0xFF
  08060758  11D1              BNE     loc_806077E  ; XREF OUT: 0x0806077E:loc_806077E
loc_806075A:
  ; XREF IN: 0x0806072E(Code_Near_Jump)
  0806075A  97F89800          LDRB.W  R0, [R7,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  0806075E  0A28              CMP     R0, #0xA
  08060760  10D0              BEQ     locret_8060784  ; XREF OUT: 0x08060784:locret_8060784
  08060762  0028              CMP     R0, #0
  08060764  18BF              IT NE
  08060766  0328              CMPNE   R0, #3
  08060768  19BF              ITTEE NE
  0806076A  0323              MOVNE   R3, #3
  0806076C  0FF27862          ADRNE.W R2, unk_8060DE8  ; XREF OUT: 0x08060DE8:unk_8060DE8
  08060770  0323              MOVEQ   R3, #3
  08060772  0FF26462          ADREQ.W R2, unk_8060DD8  ; XREF OUT: 0x08060DD8:unk_8060DD8
  08060776  2946              MOV     R1, R5
  08060778  2046              MOV     R0, R4
  0806077A  00F0DBFA          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_806077E:
  ; XREF IN: 0x08060724(Code_Near_Jump), 0x08060758(Code_Near_Jump)
  0806077E  FF28              CMP     R0, #0xFF
  08060780  18BF              IT NE
  08060782  7070              STRBNE  R0, [R6,#1]
locret_8060784:
  ; XREF IN: 0x08060760(Code_Near_Jump)
  08060784  F1BD              POP     {R0,R4-R7,PC}
