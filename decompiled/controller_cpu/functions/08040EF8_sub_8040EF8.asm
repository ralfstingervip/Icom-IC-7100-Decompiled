; ============================================================================
; Function: sub_8040EF8
; Address:  0x08040EF8 - 0x08040F64 (size=108 bytes, chunks=1)
; Callers (3):
;   <- 0x08037122 (sub_8036142) [Code_Near_Call]
;   <- 0x08037176 (sub_8036142) [Code_Near_Call]
;   <- 0x080381E4 (sub_8036142) [Code_Near_Call]
; Callees (1):
;   -> 0x08040B54 (sub_8040B54) [Code_Near_Call]
; ============================================================================

sub_8040EF8:
  ; XREF IN: 0x08037122(Code_Near_Call), 0x08037176(Code_Near_Call), 0x080381E4(Code_Near_Call)
  08040EF8  01B5              PUSH    {R0,LR}
  08040EFA  8B07              LSLS    R3, R1, #0x1E
  08040EFC  18D1              BNE     loc_8040F30  ; XREF OUT: 0x08040F30:loc_8040F30
loc_8040EFE:
  ; XREF IN: 0x08040F18(Code_Near_Jump), 0x08040F44(Code_Near_Jump)
  08040EFE  121F              SUBS    R2, R2, #4
  08040F00  21D3              BCC     loc_8040F46  ; XREF OUT: 0x08040F46:loc_8040F46
  08040F02  51F8043B          LDR.W   R3, [R1],#4
  08040F06  A3F1013C          SUB.W   R12, R3, #0x1010101
  08040F0A  2CEA030C          BIC.W   R12, R12, R3
  08040F0E  1CF0803C          ANDS.W  R12, R12, #0x80808080
  08040F12  04BF              ITT EQ
  08040F14  40F8043B          STREQ.W R3, [R0],#4
  08040F18  F1E7              BEQ     loc_8040EFE  ; XREF OUT: 0x08040EFE:loc_8040EFE
  08040F1A  9CFA8CFC          REV.W   R12, R12
  08040F1E  BCFA8CF1          CLZ.W   R1, R12
  08040F22  C1F11801          RSB.W   R1, R1, #0x18
  08040F26  8B40              LSLS    R3, R1
  08040F28  CB40              LSRS    R3, R1
  08040F2A  40F8043B          STR.W   R3, [R0],#4
  08040F2E  13E0              B       loc_8040F58  ; XREF OUT: 0x08040F58:loc_8040F58
loc_8040F30:
  ; XREF IN: 0x08040EFC(Code_Near_Jump)
  08040F30  042A              CMP     R2, #4
  08040F32  09D3              BCC     loc_8040F48  ; XREF OUT: 0x08040F48:loc_8040F48
loc_8040F34:
  ; XREF IN: 0x08040F42(Code_Near_Jump)
  08040F34  11F8013B          LDRB.W  R3, [R1],#1
  08040F38  521E              SUBS    R2, R2, #1
  08040F3A  00F8013B          STRB.W  R3, [R0],#1
  08040F3E  5BB1              CBZ     R3, loc_8040F58  ; XREF OUT: 0x08040F58:loc_8040F58
  08040F40  8B07              LSLS    R3, R1, #0x1E
  08040F42  F7D1              BNE     loc_8040F34  ; XREF OUT: 0x08040F34:loc_8040F34
  08040F44  DBE7              B       loc_8040EFE  ; XREF OUT: 0x08040EFE:loc_8040EFE
loc_8040F46:
  ; XREF IN: 0x08040F00(Code_Near_Jump)
  08040F46  121D              ADDS    R2, R2, #4
loc_8040F48:
  ; XREF IN: 0x08040F32(Code_Near_Jump)
  08040F48  5AB1              CBZ     R2, locret_8040F62  ; XREF OUT: 0x08040F62:locret_8040F62
loc_8040F4A:
  ; XREF IN: 0x08040F56(Code_Near_Jump)
  08040F4A  11F8013B          LDRB.W  R3, [R1],#1
  08040F4E  521E              SUBS    R2, R2, #1
  08040F50  00F8013B          STRB.W  R3, [R0],#1
  08040F54  03B1              CBZ     R3, loc_8040F58  ; XREF OUT: 0x08040F58:loc_8040F58
  08040F56  F8D1              BNE     loc_8040F4A  ; XREF OUT: 0x08040F4A:loc_8040F4A
loc_8040F58:
  ; XREF IN: 0x08040F2E(Code_Near_Jump), 0x08040F3E(Code_Near_Jump), 0x08040F54(Code_Near_Jump)
  08040F58  1100              MOVS    R1, R2
  08040F5A  1CBF              ITT NE
  08040F5C  0022              MOVNE   R2, #0
  08040F5E  FFF7F9FD          BLNE    sub_8040B54  ; XREF OUT: 0x08040B54:sub_8040B54
locret_8040F62:
  ; XREF IN: 0x08040F48(Code_Near_Jump)
  08040F62  01BD              POP     {R0,PC}
