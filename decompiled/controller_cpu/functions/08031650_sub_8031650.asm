; ============================================================================
; Function: sub_8031650
; Address:  0x08031650 - 0x080316FC (size=172 bytes, chunks=1)
; Callers (2):
;   <- 0x08031620 (sub_80315E4) [Code_Near_Jump]
;   <- 0x08065324 (sub_8065312) [Code_Near_Call]
; Callees (1):
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
; ============================================================================

sub_8031650:
  ; XREF IN: 0x08031620(Code_Near_Jump), 0x08065324(Code_Near_Call)
  08031650  7CB5              PUSH    {R2-R6,LR}
  08031652  DFF84844          LDR.W   R4, =byte_20001E24  ; XREF OUT: 0x08031A9C:off_8031A9C, 0x20001E24:byte_20001E24
  08031656  607C              LDRB    R0, [R4,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  08031658  00F00101          AND.W   R1, R0, #1
  0803165C  8DF80510          STRB.W  R1, [SP,#0x18+var_14+1]
  08031660  00F03000          AND.W   R0, R0, #0x30 ; '0'
  08031664  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08031668  0525              MOVS    R5, #5
  0803166A  DFF83864          LDR.W   R6, =GPIOA_CRL  ; XREF OUT: 0x08031AA4:off_8031AA4, 0x40010800:GPIOA_CRL
loc_803166E:
  ; XREF IN: 0x080316A4(Code_Near_Jump)
  0803166E  3046              MOV     R0, R6
  08031670  D0F7E5FB          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  08031674  ADF80000          STRH.W  R0, [SP,#0x18+var_18]
  08031678  9DF80100          LDRB.W  R0, [SP,#0x18+var_18+1]
  0803167C  00F00100          AND.W   R0, R0, #1
  08031680  8DF80100          STRB.W  R0, [SP,#0x18+var_18+1]
  08031684  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  08031688  C943              MVNS    R1, R1
  0803168A  01F03001          AND.W   R1, R1, #0x30 ; '0'
  0803168E  8DF80010          STRB.W  R1, [SP,#0x18+var_18]
  08031692  BDF80010          LDRH.W  R1, [SP,#0x18+var_18]
  08031696  BDF80420          LDRH.W  R2, [SP,#0x18+var_14]
  0803169A  9142              CMP     R1, R2
  0803169C  04D0              BEQ     loc_80316A8  ; XREF OUT: 0x080316A8:loc_80316A8
  0803169E  6D1E              SUBS    R5, R5, #1
  080316A0  EDB2              UXTB    R5, R5
  080316A2  002D              CMP     R5, #0
  080316A4  E3D1              BNE     loc_803166E  ; XREF OUT: 0x0803166E:loc_803166E
  080316A6  00E0              B       loc_80316AA  ; XREF OUT: 0x080316AA:loc_80316AA
loc_80316A8:
  ; XREF IN: 0x0803169C(Code_Near_Jump)
  080316A8  3DB9              CBNZ    R5, loc_80316BA  ; XREF OUT: 0x080316BA:loc_80316BA
loc_80316AA:
  ; XREF IN: 0x080316A6(Code_Near_Jump)
  080316AA  617C              LDRB    R1, [R4,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080316AC  01F0CE01          AND.W   R1, R1, #0xCE
  080316B0  0843              ORRS    R0, R1
  080316B2  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  080316B6  0843              ORRS    R0, R1
  080316B8  6074              STRB    R0, [R4,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
loc_80316BA:
  ; XREF IN: 0x080316A8(Code_Near_Jump)
  080316BA  607C              LDRB    R0, [R4,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080316BC  00F00400          AND.W   R0, R0, #4
  080316C0  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  080316C4  0525              MOVS    R5, #5
  080316C6  DFF8E063          LDR.W   R6, =GPIOD_CRL  ; XREF OUT: 0x08031AA8:off_8031AA8, 0x40011400:GPIOD_CRL
loc_80316CA:
  ; XREF IN: 0x080316E6(Code_Near_Jump)
  080316CA  3046              MOV     R0, R6
  080316CC  D0F7B7FB          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  080316D0  00F00400          AND.W   R0, R0, #4
  080316D4  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  080316D8  9DF80410          LDRB.W  R1, [SP,#0x18+var_14]
  080316DC  8842              CMP     R0, R1
  080316DE  04D0              BEQ     loc_80316EA  ; XREF OUT: 0x080316EA:loc_80316EA
  080316E0  6D1E              SUBS    R5, R5, #1
  080316E2  EDB2              UXTB    R5, R5
  080316E4  002D              CMP     R5, #0
  080316E6  F0D1              BNE     loc_80316CA  ; XREF OUT: 0x080316CA:loc_80316CA
  080316E8  00E0              B       loc_80316EC  ; XREF OUT: 0x080316EC:loc_80316EC
loc_80316EA:
  ; XREF IN: 0x080316DE(Code_Near_Jump)
  080316EA  35B9              CBNZ    R5, locret_80316FA  ; XREF OUT: 0x080316FA:locret_80316FA
loc_80316EC:
  ; XREF IN: 0x080316E8(Code_Near_Jump)
  080316EC  607C              LDRB    R0, [R4,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080316EE  00F0FB00          AND.W   R0, R0, #0xFB
  080316F2  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  080316F6  0843              ORRS    R0, R1
  080316F8  6074              STRB    R0, [R4,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
locret_80316FA:
  ; XREF IN: 0x080316EA(Code_Near_Jump)
  080316FA  73BD              POP     {R0,R1,R4-R6,PC}
