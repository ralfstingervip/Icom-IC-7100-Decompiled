; ============================================================================
; Function: sub_80322A0
; Address:  0x080322A0 - 0x08032316 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0x080324CE (App_TIM6_IRQHandler) [Code_Near_Call]
; Callees (1):
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
; ============================================================================

sub_80322A0:
  ; XREF IN: 0x080324CE(Code_Near_Call)
  080322A0  80B5              PUSH    {R7,LR}
  080322A2  9748              LDR     R0, =GPIOD_CRL  ; XREF OUT: 0x08032500:off_8032500, 0x40011400:GPIOD_CRL
  080322A4  CFF7CBFD          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  080322A8  00F00302          AND.W   R2, R0, #3
  080322AC  9549              LDR     R1, =byte_20001E24  ; XREF OUT: 0x08032504:off_8032504, 0x20001E24:byte_20001E24
  080322AE  C87D              LDRB    R0, [R1,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  080322B0  8DF80100          STRB.W  R0, [SP,#8+var_8+1]
  080322B4  087E              LDRB    R0, [R1,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  080322B6  8DF80000          STRB.W  R0, [SP,#8+var_8]
  080322BA  8B48              LDR     R0, =byte_20001F1C  ; XREF OUT: 0x080324E8:off_80324E8, 0x20001F1C:byte_20001F1C
  080322BC  032A              CMP     R2, #3
  080322BE  0ED1              BNE     loc_80322DE  ; XREF OUT: 0x080322DE:loc_80322DE
  080322C0  8178              LDRB    R1, [R0,#(byte_20001F1E - 0x20001F1C)]  ; XREF OUT: 0x20001F1E:byte_20001F1E
  080322C2  0129              CMP     R1, #1
  080322C4  04D1              BNE     loc_80322D0  ; XREF OUT: 0x080322D0:loc_80322D0
  080322C6  C178              LDRB    R1, [R0,#(byte_20001F1F - 0x20001F1C)]  ; XREF OUT: 0x20001F1F:byte_20001F1F
  080322C8  FF29              CMP     R1, #0xFF
  080322CA  23D1              BNE     locret_8032314  ; XREF OUT: 0x08032314:locret_8032314
  080322CC  0121              MOVS    R1, #1
  080322CE  20E0              B       loc_8032312  ; XREF OUT: 0x08032312:loc_8032312
loc_80322D0:
  ; XREF IN: 0x080322C4(Code_Near_Jump)
  080322D0  0229              CMP     R1, #2
  080322D2  04BF              ITT EQ
  080322D4  C178              LDRBEQ  R1, [R0,#(byte_20001F1F - 0x20001F1C)]  ; XREF OUT: 0x20001F1F:byte_20001F1F
  080322D6  FF29              CMPEQ   R1, #0xFF
  080322D8  1CD1              BNE     locret_8032314  ; XREF OUT: 0x08032314:locret_8032314
  080322DA  0221              MOVS    R1, #2
  080322DC  19E0              B       loc_8032312  ; XREF OUT: 0x08032312:loc_8032312
loc_80322DE:
  ; XREF IN: 0x080322BE(Code_Near_Jump)
  080322DE  C378              LDRB    R3, [R0,#(byte_20001F1F - 0x20001F1C)]  ; XREF OUT: 0x20001F1F:byte_20001F1F
  080322E0  012B              CMP     R3, #1
  080322E2  05D1              BNE     loc_80322F0  ; XREF OUT: 0x080322F0:loc_80322F0
  080322E4  022A              CMP     R2, #2
  080322E6  0CD1              BNE     loc_8032302  ; XREF OUT: 0x08032302:loc_8032302
  080322E8  BDF80030          LDRH.W  R3, [SP,#8+var_8]
  080322EC  5B1C              ADDS    R3, R3, #1
  080322EE  06E0              B       loc_80322FE  ; XREF OUT: 0x080322FE:loc_80322FE
loc_80322F0:
  ; XREF IN: 0x080322E2(Code_Near_Jump)
  080322F0  022B              CMP     R3, #2
  080322F2  08BF              IT EQ
  080322F4  012A              CMPEQ   R2, #1
  080322F6  04D1              BNE     loc_8032302  ; XREF OUT: 0x08032302:loc_8032302
  080322F8  BDF80030          LDRH.W  R3, [SP,#8+var_8]
  080322FC  5B1E              SUBS    R3, R3, #1
loc_80322FE:
  ; XREF IN: 0x080322EE(Code_Near_Jump)
  080322FE  ADF80030          STRH.W  R3, [SP,#8+var_8]
loc_8032302:
  ; XREF IN: 0x080322E6(Code_Near_Jump), 0x080322F6(Code_Near_Jump)
  08032302  9DF80130          LDRB.W  R3, [SP,#8+var_8+1]
  08032306  CB75              STRB    R3, [R1,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  08032308  9DF80030          LDRB.W  R3, [SP,#8+var_8]
  0803230C  0B76              STRB    R3, [R1,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  0803230E  8270              STRB    R2, [R0,#(byte_20001F1E - 0x20001F1C)]  ; XREF OUT: 0x20001F1E:byte_20001F1E
  08032310  FF21              MOVS    R1, #0xFF
loc_8032312:
  ; XREF IN: 0x080322CE(Code_Near_Jump), 0x080322DC(Code_Near_Jump)
  08032312  C170              STRB    R1, [R0,#(byte_20001F1F - 0x20001F1C)]  ; XREF OUT: 0x20001F1F:byte_20001F1F
locret_8032314:
  ; XREF IN: 0x080322CA(Code_Near_Jump), 0x080322D8(Code_Near_Jump)
  08032314  01BD              POP     {R0,PC}
