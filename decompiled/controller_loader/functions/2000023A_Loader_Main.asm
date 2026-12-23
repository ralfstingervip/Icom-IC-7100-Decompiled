; ============================================================================
; Function: Loader_Main
; Address:  0x2000023A - 0x200002AE (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0x200002B2 (sub_200002AE) [Code_Near_Jump]
; Callees (2):
;   -> 0x20000064 (sub_20000064) [Code_Near_Call]
;   -> 0x20000168 (sub_20000168) [Code_Near_Call]
; ============================================================================

Loader_Main:
  ; XREF IN: 0x200002B2(Code_Near_Jump), 0x20000008(Data_Offset)
  2000023A  70B5              PUSH    {R4-R6,LR}
  2000023C  A2B0              SUB     SP, SP, #0x88
  2000023E  0020              MOVS    R0, #0
  20000240  8DF80000          STRB.W  R0, [SP,#0x98+var_98]
  20000244  0125              MOVS    R5, #1
  20000246  0026              MOVS    R6, #0
  20000248  204C              LDR     R4, =Loader_EntryPtr  ; XREF OUT: 0x20000008:Loader_EntryPtr, 0x200002CC:off_200002CC
  2000024A  01E0              B       loc_20000250  ; XREF OUT: 0x20000250:loc_20000250
loc_2000024C:
  ; XREF IN: 0x2000026E(Code_Near_Jump), 0x20000286(Code_Near_Jump)
  2000024C  0125              MOVS    R5, #1
  2000024E  0026              MOVS    R6, #0
loc_20000250:
  ; XREF IN: 0x2000024A(Code_Near_Jump), 0x20000278(Code_Near_Jump), 0x2000028E(Code_Near_Jump), 0x20000298(Code_Near_Jump), 0x200002AC(Code_Near_Jump)
  20000250  FFF708FF          BL      sub_20000064  ; XREF OUT: 0x20000064:sub_20000064
  20000254  04F60141          ADDW    R1, R4, #0xC01
  20000258  94F8012C          LDRB.W  R2, [R4,#(byte_20000C09 - 0x20000008)]  ; XREF OUT: 0x20000C09:byte_20000C09
  2000025C  4B78              LDRB    R3, [R1,#(byte_20000C0A - 0x20000C09)]  ; XREF OUT: 0x20000C0A:byte_20000C0A
  2000025E  9A18              ADDS    R2, R3, R2
  20000260  5040              EORS    R0, R2
  20000262  C0B2              UXTB    R0, R0
  20000264  84F8010C          STRB.W  R0, [R4,#(byte_20000C09 - 0x20000008)]  ; XREF OUT: 0x20000C09:byte_20000C09
  20000268  5A1C              ADDS    R2, R3, #1
  2000026A  4A70              STRB    R2, [R1,#(byte_20000C0A - 0x20000C09)]  ; XREF OUT: 0x20000C0A:byte_20000C0A
  2000026C  FE28              CMP     R0, #0xFE
  2000026E  EDD0              BEQ     loc_2000024C  ; XREF OUT: 0x2000024C:loc_2000024C
  20000270  FD28              CMP     R0, #0xFD
  20000272  09D1              BNE     loc_20000288  ; XREF OUT: 0x20000288:loc_20000288
  20000274  EDB2              UXTB    R5, R5
  20000276  022D              CMP     R5, #2
  20000278  EAD3              BCC     loc_20000250  ; XREF OUT: 0x20000250:loc_20000250
  2000027A  00AB              ADD     R3, SP, #0x98+var_98
  2000027C  2A46              MOV     R2, R5
  2000027E  01A9              ADD     R1, SP, #0x98+var_94
  20000280  2046              MOV     R0, R4
  20000282  FFF771FF          BL      sub_20000168  ; XREF OUT: 0x20000168:sub_20000168
  20000286  E1E7              B       loc_2000024C  ; XREF OUT: 0x2000024C:loc_2000024C
loc_20000288:
  ; XREF IN: 0x20000272(Code_Near_Jump)
  20000288  FF28              CMP     R0, #0xFF
  2000028A  08BF              IT EQ
  2000028C  0126              MOVEQ   R6, #1
  2000028E  DFD0              BEQ     loc_20000250  ; XREF OUT: 0x20000250:loc_20000250
  20000290  EDB2              UXTB    R5, R5
  20000292  852D              CMP     R5, #0x85
  20000294  28BF              IT CS
  20000296  0125              MOVCS   R5, #1
  20000298  DAD2              BCS     loc_20000250  ; XREF OUT: 0x20000250:loc_20000250
  2000029A  0EB1              CBZ     R6, loc_200002A0  ; XREF OUT: 0x200002A0:loc_200002A0
  2000029C  40F0F000          ORR.W   R0, R0, #0xF0
loc_200002A0:
  ; XREF IN: 0x2000029A(Code_Near_Jump)
  200002A0  0026              MOVS    R6, #0
  200002A2  01A9              ADD     R1, SP, #0x98+var_94
  200002A4  6918              ADDS    R1, R5, R1
  200002A6  01F8010C          STRB.W  R0, [R1,#-1]
  200002AA  6D1C              ADDS    R5, R5, #1
  200002AC  D0E7              B       loc_20000250  ; XREF OUT: 0x20000250:loc_20000250
