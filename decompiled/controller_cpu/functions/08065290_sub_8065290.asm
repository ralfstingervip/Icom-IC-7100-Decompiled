; ============================================================================
; Function: sub_8065290
; Address:  0x08065290 - 0x080652EE (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0x08064E40 (sub_8064DA4) [Code_Near_Call]
; ============================================================================

sub_8065290:
  ; XREF IN: 0x08064E40(Code_Near_Call)
  08065290  82B0              SUB     SP, SP, #8
  08065292  2420              MOVS    R0, #0x24 ; '$'
  08065294  5E49              LDR     R1, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  08065296  C97D              LDRB    R1, [R1,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  08065298  8DF80510          STRB.W  R1, [SP,#8+var_4+1]
  0806529C  5C49              LDR     R1, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  0806529E  097E              LDRB    R1, [R1,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  080652A0  8DF80410          STRB.W  R1, [SP,#8+var_4]
loc_80652A4:
  ; XREF IN: 0x080652E8(Code_Near_Jump)
  080652A4  5A49              LDR     R1, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  080652A6  C97D              LDRB    R1, [R1,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  080652A8  8DF80110          STRB.W  R1, [SP,#8+var_8+1]
  080652AC  5849              LDR     R1, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  080652AE  097E              LDRB    R1, [R1,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  080652B0  8DF80010          STRB.W  R1, [SP,#8+var_8]
  080652B4  5549              LDR     R1, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  080652B6  0978              LDRB    R1, [R1]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  080652B8  1239              SUBS    R1, #0x12
  080652BA  0222              MOVS    R2, #2
  080652BC  91FBF2F3          SDIV.W  R3, R1, R2
  080652C0  03FB1213          MLS.W   R3, R3, R2, R1
  080652C4  002B              CMP     R3, #0
  080652C6  07D1              BNE     loc_80652D8  ; XREF OUT: 0x080652D8:loc_80652D8
  080652C8  BDF90010          LDRSH.W R1, [SP,#8+var_8]
  080652CC  09B2              SXTH    R1, R1
  080652CE  BDF90420          LDRSH.W R2, [SP,#8+var_4]
  080652D2  12B2              SXTH    R2, R2
  080652D4  891A              SUBS    R1, R1, R2
  080652D6  06E0              B       loc_80652E6  ; XREF OUT: 0x080652E6:loc_80652E6
loc_80652D8:
  ; XREF IN: 0x080652C6(Code_Near_Jump)
  080652D8  BDF90410          LDRSH.W R1, [SP,#8+var_4]
  080652DC  09B2              SXTH    R1, R1
  080652DE  BDF90020          LDRSH.W R2, [SP,#8+var_8]
  080652E2  12B2              SXTH    R2, R2
  080652E4  891A              SUBS    R1, R1, R2
loc_80652E6:
  ; XREF IN: 0x080652D6(Code_Near_Jump)
  080652E6  8142              CMP     R1, R0
  080652E8  DCDB              BLT     loc_80652A4  ; XREF OUT: 0x080652A4:loc_80652A4
  080652EA  02B0              ADD     SP, SP, #8
  080652EC  7047              BX      LR
