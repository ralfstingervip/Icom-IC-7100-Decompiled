; ============================================================================
; Function: App_TIM6_IRQHandler
; Address:  0x080324BE - 0x080324E6 (size=40 bytes, chunks=1)
; Callees (3):
;   -> 0x080023A8 (sub_80023A8) [Code_Near_Call]
;   -> 0x080322A0 (sub_80322A0) [Code_Near_Call]
;   -> 0x08032456 (sub_8032456) [Code_Near_Call]
; ============================================================================

App_TIM6_IRQHandler:
  ; XREF IN: 0x08004118(Data_Offset)
  080324BE  10B5              PUSH    {R4,LR}
  080324C0  0121              MOVS    R1, #1
  080324C2  0B48              LDR     R0, =TIM6_CR1  ; XREF OUT: 0x080324F0:off_80324F0, 0x40001000:TIM6_CR1
  080324C4  CFF770FF          BL      sub_80023A8  ; XREF OUT: 0x080023A8:sub_80023A8
  080324C8  074C              LDR     R4, =byte_20001F1C  ; XREF OUT: 0x080324E8:off_80324E8, 0x20001F1C:byte_20001F1C
  080324CA  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F1C:byte_20001F1C
  080324CC  08B1              CBZ     R0, loc_80324D2  ; XREF OUT: 0x080324D2:loc_80324D2
  080324CE  FFF7E7FE          BL      sub_80322A0  ; XREF OUT: 0x080322A0:sub_80322A0
loc_80324D2:
  ; XREF IN: 0x080324CC(Code_Near_Jump)
  080324D2  2079              LDRB    R0, [R4,#(byte_20001F20 - 0x20001F1C)]  ; XREF OUT: 0x20001F20:byte_20001F20
  080324D4  0128              CMP     R0, #1
  080324D6  03D1              BNE     loc_80324E0  ; XREF OUT: 0x080324E0:loc_80324E0
  080324D8  FFF7BDFF          BL      sub_8032456  ; XREF OUT: 0x08032456:sub_8032456
  080324DC  0020              MOVS    R0, #0
  080324DE  00E0              B       loc_80324E2  ; XREF OUT: 0x080324E2:loc_80324E2
loc_80324E0:
  ; XREF IN: 0x080324D6(Code_Near_Jump)
  080324E0  0120              MOVS    R0, #1
loc_80324E2:
  ; XREF IN: 0x080324DE(Code_Near_Jump)
  080324E2  2071              STRB    R0, [R4,#(byte_20001F20 - 0x20001F1C)]  ; XREF OUT: 0x20001F20:byte_20001F20
  080324E4  10BD              POP     {R4,PC}
