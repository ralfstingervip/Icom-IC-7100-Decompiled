; ============================================================================
; Function: sub_8032278
; Address:  0x08032278 - 0x080322A0 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0x08031BA2 (sub_8031B00) [Code_Near_Jump]
;   <- 0x08064C9C (sub_8064C28) [Code_Near_Call]
; ============================================================================

sub_8032278:
  ; XREF IN: 0x08031BA2(Code_Near_Jump), 0x08064C9C(Code_Near_Call)
  08032278  9E48              LDR     R0, =byte_200017B4  ; XREF OUT: 0x080324F4:off_80324F4, 0x200017B4:byte_200017B4
  0803227A  C078              LDRB    R0, [R0,#(byte_200017B7 - 0x200017B4)]  ; XREF OUT: 0x200017B7:byte_200017B7
  0803227C  0006              LSLS    R0, R0, #0x18
  0803227E  06D4              BMI     loc_803228E  ; XREF OUT: 0x0803228E:loc_803228E
  08032280  9D48              LDR     R0, =NVIC_ISER0  ; XREF OUT: 0x080324F8:off_80324F8, 0xE000E100:NVIC_ISER0
  08032282  4021              MOVS    R1, #0x40 ; '@'
  08032284  0160              STR     R1, [R0]  ; XREF OUT: 0xE000E100:NVIC_ISER0
  08032286  8021              MOVS    R1, #0x80
  08032288  0160              STR     R1, [R0]  ; XREF OUT: 0xE000E100:NVIC_ISER0
  0803228A  0020              MOVS    R0, #0
  0803228C  05E0              B       loc_803229A  ; XREF OUT: 0x0803229A:loc_803229A
loc_803228E:
  ; XREF IN: 0x0803227E(Code_Near_Jump)
  0803228E  9B48              LDR     R0, =NVIC_ICER0  ; XREF OUT: 0x080324FC:off_80324FC, 0xE000E180:NVIC_ICER0
  08032290  4021              MOVS    R1, #0x40 ; '@'
  08032292  0160              STR     R1, [R0]  ; XREF OUT: 0xE000E180:NVIC_ICER0
  08032294  8021              MOVS    R1, #0x80
  08032296  0160              STR     R1, [R0]  ; XREF OUT: 0xE000E180:NVIC_ICER0
  08032298  0120              MOVS    R0, #1
loc_803229A:
  ; XREF IN: 0x0803228C(Code_Near_Jump)
  0803229A  9349              LDR     R1, =byte_20001F1C  ; XREF OUT: 0x080324E8:off_80324E8, 0x20001F1C:byte_20001F1C
  0803229C  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001F1C:byte_20001F1C
  0803229E  7047              BX      LR
