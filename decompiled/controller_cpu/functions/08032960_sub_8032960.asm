; ============================================================================
; Function: sub_8032960
; Address:  0x08032960 - 0x08032A52 (size=242 bytes, chunks=1)
; Callers (5):
;   <- 0x08030ED6 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030F48 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08032942 (sub_8032918) [Code_Near_Call]
;   <- 0x080643B0 (sub_8064390) [Code_Near_Call]
;   <- 0x08066B70 (sub_8066AB6) [Code_Near_Call]
; Callees (6):
;   -> 0x08001A30 (sub_8001A30) [Code_Near_Call]
;   -> 0x08001A00 (sub_8001A00) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08032A52 (sub_8032A52) [Code_Near_Call]
;   -> 0x08032B38 (sub_8032B38) [Code_Near_Call]
;   -> 0x08032A94 (sub_8032A94) [Code_Near_Call]
; ============================================================================

sub_8032960:
  ; XREF IN: 0x08030ED6(Code_Near_Call), 0x08030F48(Code_Near_Call), 0x08032942(Code_Near_Call), 0x080643B0(Code_Near_Call), 0x08066B70(Code_Near_Call)
  08032960  30B5              PUSH    {R4,R5,LR}
  08032962  87B0              SUB     SP, SP, #0x1C
  08032964  DFF8D803          LDR.W   R0, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032968  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  0803296A  0091              STR     R1, [SP,#0x28+var_28]
  0803296C  8907              LSLS    R1, R1, #0x1E
  0803296E  6ED4              BMI     loc_8032A4E  ; XREF OUT: 0x08032A4E:loc_8032A4E
  08032970  9DF80010          LDRB.W  R1, [SP,#0x28+var_28]
  08032974  8906              LSLS    R1, R1, #0x1A
  08032976  09D5              BPL     loc_803298C  ; XREF OUT: 0x0803298C:loc_803298C
  08032978  72B6              CPSID   I
  0803297A  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  0803297C  01F0DF01          AND.W   R1, R1, #0xDF
  08032980  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032982  62B6              CPSIE   I
  08032984  DFF8D413          LDR.W   R1, =byte_20001C8C  ; XREF OUT: 0x08032D5C:off_8032D5C, 0x20001C8C:byte_20001C8C
  08032988  F122              MOVS    R2, #0xF1
  0803298A  0DE0              B       loc_80329A8  ; XREF OUT: 0x080329A8:loc_80329A8
loc_803298C:
  ; XREF IN: 0x08032976(Code_Near_Jump)
  0803298C  9DF80010          LDRB.W  R1, [SP,#0x28+var_28]
  08032990  4906              LSLS    R1, R1, #0x19
  08032992  29D5              BPL     loc_80329E8  ; XREF OUT: 0x080329E8:loc_80329E8
  08032994  DFF8C013          LDR.W   R1, =word_20001F10  ; XREF OUT: 0x08032D58:off_8032D58, 0x20001F10:word_20001F10
  08032998  4A78              LDRB    R2, [R1,#(word_20001F10+1 - 0x20001F10)]  ; XREF OUT: 0x20001F11
  0803299A  052A              CMP     R2, #5
  0803299C  57D3              BCC     loc_8032A4E  ; XREF OUT: 0x08032A4E:loc_8032A4E
  0803299E  0022              MOVS    R2, #0
  080329A0  4A70              STRB    R2, [R1,#(word_20001F10+1 - 0x20001F10)]  ; XREF OUT: 0x20001F11
  080329A2  DFF8B813          LDR.W   R1, =byte_20001C8C  ; XREF OUT: 0x08032D5C:off_8032D5C, 0x20001C8C:byte_20001C8C
  080329A6  F022              MOVS    R2, #0xF0
loc_80329A8:
  ; XREF IN: 0x0803298A(Code_Near_Jump)
  080329A8  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20001C8C:byte_20001C8C
  080329AA  DFF89843          LDR.W   R4, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  080329AE  0121              MOVS    R1, #1
  080329B0  6170              STRB    R1, [R4,#(byte_20001F27 - 0x20001F26)]  ; XREF OUT: 0x20001F27:byte_20001F27
  080329B2  72B6              CPSID   I
  080329B4  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  080329B6  41F00201          ORR.W   R1, R1, #2
  080329BA  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  080329BC  0020              MOVS    R0, #0
  080329BE  A070              STRB    R0, [R4,#(byte_20001F28 - 0x20001F26)]  ; XREF OUT: 0x20001F28:byte_20001F28
  080329C0  DFF88453          LDR.W   R5, =USART3_SR  ; XREF OUT: 0x08032D48:off_8032D48, 0x40004800:USART3_SR
  080329C4  FE21              MOVS    R1, #0xFE
  080329C6  2846              MOV     R0, R5
  080329C8  CFF732F8          BL      sub_8001A30  ; XREF OUT: 0x08001A30:sub_8001A30
  080329CC  FE20              MOVS    R0, #0xFE
  080329CE  E070              STRB    R0, [R4,#(byte_20001F29 - 0x20001F26)]  ; XREF OUT: 0x20001F29:byte_20001F29
  080329D0  0122              MOVS    R2, #1
  080329D2  40F22661          MOVW    R1, #0x626
  080329D6  2846              MOV     R0, R5
  080329D8  CFF712F8          BL      sub_8001A00  ; XREF OUT: 0x08001A00:sub_8001A00
  080329DC  62B6              CPSIE   I
  080329DE  DFF86C03          LDR.W   R0, =word_20001F88  ; XREF OUT: 0x08032D4C:off_8032D4C, 0x20001F88:word_20001F88
  080329E2  0021              MOVS    R1, #0
  080329E4  C170              STRB    R1, [R0,#(word_20001F8A+1 - 0x20001F88)]  ; XREF OUT: 0x20001F8B
  080329E6  32E0              B       loc_8032A4E  ; XREF OUT: 0x08032A4E:loc_8032A4E
loc_80329E8:
  ; XREF IN: 0x08032992(Code_Near_Jump)
  080329E8  DFF87413          LDR.W   R1, =byte_20001E24  ; XREF OUT: 0x08032D60:off_8032D60, 0x20001E24:byte_20001E24
  080329EC  9DF80020          LDRB.W  R2, [SP,#0x28+var_28]
  080329F0  D206              LSLS    R2, R2, #0x1B
  080329F2  10D5              BPL     loc_8032A16  ; XREF OUT: 0x08032A16:loc_8032A16
  080329F4  72B6              CPSID   I
  080329F6  0278              LDRB    R2, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  080329F8  02F0EF02          AND.W   R2, R2, #0xEF
  080329FC  0270              STRB    R2, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  080329FE  62B6              CPSIE   I
  08032A00  72B6              CPSID   I
  08032A02  DFF86043          LDR.W   R4, =unk_20001E44  ; XREF OUT: 0x08032D64:off_8032D64, 0x20001E44:unk_20001E44
  08032A06  2022              MOVS    R2, #0x20 ; ' '
  08032A08  2046              MOV     R0, R4
  08032A0A  FDF73DFE          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08032A0E  62B6              CPSIE   I
  08032A10  2022              MOVS    R2, #0x20 ; ' '
  08032A12  2146              MOV     R1, R4
  08032A14  15E0              B       loc_8032A42  ; XREF OUT: 0x08032A42:loc_8032A42
loc_8032A16:
  ; XREF IN: 0x080329F2(Code_Near_Jump)
  08032A16  CD48              LDR     R0, =word_20001F88  ; XREF OUT: 0x08032D4C:off_8032D4C, 0x20001F88:word_20001F88
  08032A18  0A78              LDRB    R2, [R1]  ; XREF OUT: 0x20001E24:byte_20001E24
  08032A1A  012A              CMP     R2, #1
  08032A1C  0DD1              BNE     loc_8032A3A  ; XREF OUT: 0x08032A3A:loc_8032A3A
  08032A1E  0278              LDRB    R2, [R0]  ; XREF OUT: 0x20001F88:word_20001F88
  08032A20  7D2A              CMP     R2, #0x7D ; '}'
  08032A22  0AD3              BCC     loc_8032A3A  ; XREF OUT: 0x08032A3A:loc_8032A3A
  08032A24  0021              MOVS    R1, #0
  08032A26  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F88:word_20001F88
  08032A28  01A8              ADD     R0, SP, #0x28+var_24
  08032A2A  00F012F8          BL      sub_8032A52  ; XREF OUT: 0x08032A52:sub_8032A52
  08032A2E  1122              MOVS    R2, #0x11
  08032A30  01A9              ADD     R1, SP, #0x28+var_24
  08032A32  5020              MOVS    R0, #0x50 ; 'P'
  08032A34  00F080F8          BL      sub_8032B38  ; XREF OUT: 0x08032B38:sub_8032B38
  08032A38  09E0              B       loc_8032A4E  ; XREF OUT: 0x08032A4E:loc_8032A4E
loc_8032A3A:
  ; XREF IN: 0x08032A1C(Code_Near_Jump), 0x08032A22(Code_Near_Jump)
  08032A3A  C078              LDRB    R0, [R0,#(word_20001F8A+1 - 0x20001F88)]  ; XREF OUT: 0x20001F8B
  08032A3C  1928              CMP     R0, #0x19
  08032A3E  04D3              BCC     loc_8032A4A  ; XREF OUT: 0x08032A4A:loc_8032A4A
  08032A40  0122              MOVS    R2, #1
loc_8032A42:
  ; XREF IN: 0x08032A14(Code_Near_Jump)
  08032A42  0020              MOVS    R0, #0
  08032A44  00F078F8          BL      sub_8032B38  ; XREF OUT: 0x08032B38:sub_8032B38
  08032A48  01E0              B       loc_8032A4E  ; XREF OUT: 0x08032A4E:loc_8032A4E
loc_8032A4A:
  ; XREF IN: 0x08032A3E(Code_Near_Jump)
  08032A4A  00F023F8          BL      sub_8032A94  ; XREF OUT: 0x08032A94:sub_8032A94
loc_8032A4E:
  ; XREF IN: 0x0803296E(Code_Near_Jump), 0x0803299C(Code_Near_Jump), 0x080329E6(Code_Near_Jump), 0x08032A38(Code_Near_Jump), 0x08032A48(Code_Near_Jump)
  08032A4E  07B0              ADD     SP, SP, #0x1C
  08032A50  30BD              POP     {R4,R5,PC}
