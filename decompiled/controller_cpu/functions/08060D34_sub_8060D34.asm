; ============================================================================
; Function: sub_8060D34
; Address:  0x08060D34 - 0x08060D92 (size=94 bytes, chunks=1)
; Callers (71):
;   <- 0x080601E2 (sub_80601D4) [Code_Near_Call]
;   <- 0x080601FC (sub_80601EE) [Code_Near_Call]
;   <- 0x0806023E (sub_8060208) [Code_Near_Call]
;   <- 0x08060250 (sub_8060208) [Code_Near_Call]
;   <- 0x0806026A (sub_806025C) [Code_Near_Call]
;   <- 0x08060284 (sub_8060276) [Code_Near_Call]
;   <- 0x0806029E (sub_8060290) [Code_Near_Call]
;   <- 0x080602B8 (sub_80602AA) [Code_Near_Call]
;   <- 0x080602D2 (sub_80602C4) [Code_Near_Call]
;   <- 0x080602EC (sub_80602DE) [Code_Near_Call]
;   <- 0x08060306 (sub_80602F8) [Code_Near_Call]
;   <- 0x0806034A (sub_806033C) [Code_Near_Call]
;   <- 0x08060364 (sub_8060356) [Code_Near_Call]
;   <- 0x0806037E (sub_8060370) [Code_Near_Call]
;   <- 0x08060398 (sub_806038A) [Code_Near_Call]
;   <- 0x080603B2 (sub_80603A4) [Code_Near_Call]
;   <- 0x080603CC (sub_80603BE) [Code_Near_Call]
;   <- 0x080603F6 (sub_80603D8) [Code_Near_Call]
;   <- 0x0806041C (sub_80603D8) [Code_Near_Call]
;   <- 0x0806043E (sub_80603D8) [Code_Near_Call]
;   <- 0x08060460 (sub_80603D8) [Code_Near_Call]
;   <- 0x080605E6 (sub_80605D8) [Code_Near_Call]
;   <- 0x08060600 (sub_80605F2) [Code_Near_Call]
;   <- 0x08060624 (sub_806060C) [Code_Near_Call]
;   <- 0x0806063E (sub_8060630) [Code_Near_Call]
;   <- 0x08060658 (sub_806064A) [Code_Near_Call]
;   <- 0x08060672 (sub_8060664) [Code_Near_Call]
;   <- 0x0806068C (sub_806067E) [Code_Near_Call]
;   <- 0x080606AC (sub_8060698) [Code_Near_Call]
;   <- 0x080606D0 (sub_8060698) [Code_Near_Call]
;   <- 0x080606EA (sub_80606DC) [Code_Near_Call]
;   <- 0x08060704 (sub_80606F6) [Code_Near_Call]
;   <- 0x0806071E (sub_8060710) [Code_Near_Call]
;   <- 0x08060752 (sub_8060710) [Code_Near_Call]
;   <- 0x0806077A (sub_8060710) [Code_Near_Call]
;   <- 0x08060794 (sub_8060786) [Code_Near_Call]
;   <- 0x080607B2 (sub_8060786) [Code_Near_Call]
;   <- 0x080607E2 (sub_8060786) [Code_Near_Call]
;   <- 0x08060806 (sub_8060786) [Code_Near_Call]
;   <- 0x0806088E (sub_8060814) [Code_Near_Call]
;   <- 0x08060900 (sub_80608E0) [Code_Near_Call]
;   <- 0x08060922 (sub_80608E0) [Code_Near_Call]
;   <- 0x08060940 (sub_8060932) [Code_Near_Call]
;   <- 0x08060964 (sub_8060956) [Code_Near_Call]
;   <- 0x08060986 (sub_8060956) [Code_Near_Call]
;   <- 0x080609A0 (sub_8060992) [Code_Near_Call]
;   <- 0x080609BA (sub_8060992) [Code_Near_Call]
;   <- 0x080609D4 (sub_80609C6) [Code_Near_Call]
;   <- 0x08060A04 (sub_80609F6) [Code_Near_Call]
;   <- 0x08060A28 (sub_8060A1A) [Code_Near_Call]
;   ... (21 more callers)
; Callees (1):
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
; ============================================================================

sub_8060D34:
  ; XREF IN: 0x080601E2(Code_Near_Call), 0x080601FC(Code_Near_Call), 0x0806023E(Code_Near_Call), 0x08060250(Code_Near_Call), 0x0806026A(Code_Near_Call), 0x08060284(Code_Near_Call), 0x0806029E(Code_Near_Call), 0x080602B8(Code_Near_Call), ... (+63)
  08060D34  2DE9FC44          PUSH.W  {R2-R7,R10,LR}
  08060D38  0446              MOV     R4, R0
  08060D3A  0D46              MOV     R5, R1
  08060D3C  9246              MOV     R10, R2
  08060D3E  1E46              MOV     R6, R3
  08060D40  FF27              MOVS    R7, #0xFF
  08060D42  1EB3              CBZ     R6, loc_8060D8C  ; XREF OUT: 0x08060D8C:loc_8060D8C
loc_8060D44:
  ; XREF IN: 0x08060D8A(Code_Near_Jump)
  08060D44  0522              MOVS    R2, #5
  08060D46  5146              MOV     R1, R10
  08060D48  00A8              ADD     R0, SP, #0x20+var_20
  08060D4A  CFF79DFC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08060D4E  9DF80200          LDRB.W  R0, [SP,#0x20+var_1E]
  08060D52  0028              CMP     R0, #0
  08060D54  04BF              ITT EQ
  08060D56  9DF80310          LDRBEQ.W R1, [SP,#0x20+var_1D]
  08060D5A  0029              CMPEQ   R1, #0
  08060D5C  16D0              BEQ     loc_8060D8C  ; XREF OUT: 0x08060D8C:loc_8060D8C
  08060D5E  9DF80010          LDRB.W  R1, [SP,#0x20+var_20]
  08060D62  8C42              CMP     R4, R1
  08060D64  0ED3              BCC     loc_8060D84  ; XREF OUT: 0x08060D84:loc_8060D84
  08060D66  4018              ADDS    R0, R0, R1
  08060D68  8442              CMP     R4, R0
  08060D6A  0BDA              BGE     loc_8060D84  ; XREF OUT: 0x08060D84:loc_8060D84
  08060D6C  9DF80100          LDRB.W  R0, [SP,#0x20+var_1F]
  08060D70  8542              CMP     R5, R0
  08060D72  07D3              BCC     loc_8060D84  ; XREF OUT: 0x08060D84:loc_8060D84
  08060D74  9DF80310          LDRB.W  R1, [SP,#0x20+var_1D]
  08060D78  0818              ADDS    R0, R1, R0
  08060D7A  8542              CMP     R5, R0
  08060D7C  B8BF              IT LT
  08060D7E  9DF80470          LDRBLT.W R7, [SP,#0x20+var_1C]
  08060D82  03DB              BLT     loc_8060D8C  ; XREF OUT: 0x08060D8C:loc_8060D8C
loc_8060D84:
  ; XREF IN: 0x08060D64(Code_Near_Jump), 0x08060D6A(Code_Near_Jump), 0x08060D72(Code_Near_Jump)
  08060D84  0AF2050A          ADDW    R10, R10, #5
  08060D88  761E              SUBS    R6, R6, #1
  08060D8A  DBD1              BNE     loc_8060D44  ; XREF OUT: 0x08060D44:loc_8060D44
loc_8060D8C:
  ; XREF IN: 0x08060D42(Code_Near_Jump), 0x08060D5C(Code_Near_Jump), 0x08060D82(Code_Near_Jump)
  08060D8C  3846              MOV     R0, R7
  08060D8E  BDE8F684          POP.W   {R1,R2,R4-R7,R10,PC}
