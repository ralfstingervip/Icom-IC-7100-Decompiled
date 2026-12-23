; ============================================================================
; Function: sub_8031182
; Address:  0x08031182 - 0x080311B4 (size=50 bytes, chunks=1)
; Callers (2):
;   <- 0x08030ED2 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08066B7C (sub_8066AB6) [Code_Near_Call]
; Callees (2):
;   -> 0x08001B60 (sub_8001B60) [Code_Near_Call]
;   -> 0x08002352 (sub_8002352) [Code_Near_Call]
; ============================================================================

sub_8031182:
  ; XREF IN: 0x08030ED2(Code_Near_Call), 0x08066B7C(Code_Near_Call)
  08031182  38B5              PUSH    {R3-R5,LR}
  08031184  0B4D              LDR     R5, =byte_20001FB8  ; XREF OUT: 0x080311B4:off_80311B4, 0x20001FB8:byte_20001FB8
  08031186  0E4C              LDR     R4, =byte_200017B4  ; XREF OUT: 0x080311C0:off_80311C0, 0x200017B4:byte_200017B4
  08031188  6079              LDRB    R0, [R4,#(byte_200017B9 - 0x200017B4)]  ; XREF OUT: 0x200017B9:byte_200017B9
  0803118A  2978              LDRB    R1, [R5]  ; XREF OUT: 0x20001FB8:byte_20001FB8
  0803118C  8842              CMP     R0, R1
  0803118E  04D0              BEQ     loc_803119A  ; XREF OUT: 0x0803119A:loc_803119A
  08031190  6079              LDRB    R0, [R4,#(byte_200017B9 - 0x200017B4)]  ; XREF OUT: 0x200017B9:byte_200017B9
  08031192  D0F7E5FC          BL      sub_8001B60  ; XREF OUT: 0x08001B60:sub_8001B60
  08031196  6079              LDRB    R0, [R4,#(byte_200017B9 - 0x200017B4)]  ; XREF OUT: 0x200017B9:byte_200017B9
  08031198  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FB8:byte_20001FB8
loc_803119A:
  ; XREF IN: 0x0803118E(Code_Near_Jump)
  0803119A  074D              LDR     R5, =byte_20001FB9  ; XREF OUT: 0x080311B8:off_80311B8, 0x20001FB9:byte_20001FB9
  0803119C  2079              LDRB    R0, [R4,#(byte_200017B8 - 0x200017B4)]  ; XREF OUT: 0x200017B8:byte_200017B8
  0803119E  2978              LDRB    R1, [R5]  ; XREF OUT: 0x20001FB9:byte_20001FB9
  080311A0  8842              CMP     R0, R1
  080311A2  06D0              BEQ     locret_80311B2  ; XREF OUT: 0x080311B2:locret_80311B2
  080311A4  2079              LDRB    R0, [R4,#(byte_200017B8 - 0x200017B4)]  ; XREF OUT: 0x200017B8:byte_200017B8
  080311A6  4100              LSLS    R1, R0, #1
  080311A8  0448              LDR     R0, =TIM4_CR1  ; XREF OUT: 0x080311BC:off_80311BC, 0x40000800:TIM4_CR1
  080311AA  D1F7D2F8          BL      sub_8002352  ; XREF OUT: 0x08002352:sub_8002352
  080311AE  2079              LDRB    R0, [R4,#(byte_200017B8 - 0x200017B4)]  ; XREF OUT: 0x200017B8:byte_200017B8
  080311B0  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FB9:byte_20001FB9
locret_80311B2:
  ; XREF IN: 0x080311A2(Code_Near_Jump)
  080311B2  31BD              POP     {R0,R4,R5,PC}
