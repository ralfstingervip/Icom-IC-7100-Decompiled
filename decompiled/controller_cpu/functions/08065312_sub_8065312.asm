; ============================================================================
; Function: sub_8065312
; Address:  0x08065312 - 0x0806533C (size=42 bytes, chunks=1)
; Callers (13):
;   <- 0x08064CEE (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D14 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D74 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064DEC (sub_8064DA4) [Code_Near_Call]
;   <- 0x08064E24 (sub_8064DA4) [Code_Near_Call]
;   <- 0x08064E5A (sub_8064DA4) [Code_Near_Call]
;   <- 0x08064EEA (sub_8064E9C) [Code_Near_Call]
;   <- 0x08065022 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065098 (sub_8064F6A) [Code_Near_Call]
;   <- 0x080650FC (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065166 (sub_8064F6A) [Code_Near_Call]
;   <- 0x080651C2 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065226 (sub_8064F6A) [Code_Near_Call]
; Callees (7):
;   -> 0x080316FC (sub_80316FC) [Code_Near_Call]
;   -> 0x080317C8 (sub_80317C8) [Code_Near_Call]
;   -> 0x08031738 (sub_8031738) [Code_Near_Call]
;   -> 0x08031622 (sub_8031622) [Code_Near_Call]
;   -> 0x08031650 (sub_8031650) [Code_Near_Call]
;   -> 0x08032526 (sub_8032526) [Code_Near_Call]
;   -> 0x0803264A (sub_803264A) [Code_Near_Call]
; ============================================================================

sub_8065312:
  ; XREF IN: 0x08064CEE(Code_Near_Call), 0x08064D14(Code_Near_Call), 0x08064D74(Code_Near_Call), 0x08064DEC(Code_Near_Call), 0x08064E24(Code_Near_Call), 0x08064E5A(Code_Near_Call), 0x08064EEA(Code_Near_Call), 0x08065022(Code_Near_Call), ... (+5)
  08065312  80B5              PUSH    {R7,LR}
  08065314  CCF7F2F9          BL      sub_80316FC  ; XREF OUT: 0x080316FC:sub_80316FC
  08065318  CCF756FA          BL      sub_80317C8  ; XREF OUT: 0x080317C8:sub_80317C8
  0806531C  CCF70CFA          BL      sub_8031738  ; XREF OUT: 0x08031738:sub_8031738
  08065320  CCF77FF9          BL      sub_8031622  ; XREF OUT: 0x08031622:sub_8031622
  08065324  CCF794F9          BL      sub_8031650  ; XREF OUT: 0x08031650:sub_8031650
  08065328  CDF7FDF8          BL      sub_8032526  ; XREF OUT: 0x08032526:sub_8032526
  0806532C  CDF78DF9          BL      sub_803264A  ; XREF OUT: 0x0803264A:sub_803264A
  08065330  3748              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  08065332  817C              LDRB    R1, [R0,#(byte_20001E36 - 0x20001E24)]  ; XREF OUT: 0x20001E36:byte_20001E36
  08065334  01F0FC01          AND.W   R1, R1, #0xFC
  08065338  8174              STRB    R1, [R0,#(byte_20001E36 - 0x20001E24)]  ; XREF OUT: 0x20001E36:byte_20001E36
  0806533A  01BD              POP     {R0,PC}
