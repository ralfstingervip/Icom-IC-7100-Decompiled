; ============================================================================
; Function: sub_8040352
; Address:  0x08040352 - 0x080403BE (size=108 bytes, chunks=1)
; Callers (2):
;   <- 0x080402DE (sub_80402C2) [Code_Near_Call]
;   <- 0x080402FC (sub_80402C2) [Code_Near_Call]
; ============================================================================

sub_8040352:
  ; XREF IN: 0x080402DE(Code_Near_Call), 0x080402FC(Code_Near_Call)
  08040352  42F21073          MOVW    R3, #0x2710
  08040356  9842              CMP     R0, R3
  08040358  00D3              BCC     loc_804035C  ; XREF OUT: 0x0804035C:loc_804035C
  0804035A  7047              BX      LR
loc_804035C:
  ; XREF IN: 0x08040358(Code_Near_Jump)
  0804035C  F0B4              PUSH    {R4-R7}
  0804035E  0023              MOVS    R3, #0
  08040360  4FF47A74          MOV.W   R4, #0x3E8
  08040364  0026              MOVS    R6, #0
  08040366  0A25              MOVS    R5, #0xA
  08040368  00E0              B       loc_804036C  ; XREF OUT: 0x0804036C:loc_804036C
loc_804036A:
  ; XREF IN: 0x080403B8(Code_Near_Jump)
  0804036A  16B9              CBNZ    R6, loc_8040372  ; XREF OUT: 0x08040372:loc_8040372
loc_804036C:
  ; XREF IN: 0x08040368(Code_Near_Jump)
  0804036C  90FBF4F7          SDIV.W  R7, R0, R4
  08040370  EFB1              CBZ     R7, loc_80403AE  ; XREF OUT: 0x080403AE:loc_80403AE
loc_8040372:
  ; XREF IN: 0x0804036A(Code_Near_Jump)
  08040372  90FBF4F7          SDIV.W  R7, R0, R4
  08040376  6EB1              CBZ     R6, loc_8040394  ; XREF OUT: 0x08040394:loc_8040394
  08040378  002F              CMP     R7, #0
  0804037A  08BF              IT EQ
  0804037C  032B              CMPEQ   R3, #3
  0804037E  09D1              BNE     loc_8040394  ; XREF OUT: 0x08040394:loc_8040394
  08040380  1778              LDRB    R7, [R2]
  08040382  07F1010C          ADD.W   R12, R7, #1
  08040386  82F800C0          STRB.W  R12, [R2]
  0804038A  00F1300C          ADD.W   R12, R0, #0x30 ; '0'
  0804038E  07F801C0          STRB.W  R12, [R7,R1]
  08040392  0CE0              B       loc_80403AE  ; XREF OUT: 0x080403AE:loc_80403AE
loc_8040394:
  ; XREF IN: 0x08040376(Code_Near_Jump), 0x0804037E(Code_Near_Jump)
  08040394  1678              LDRB    R6, [R2]
  08040396  06F1010C          ADD.W   R12, R6, #1
  0804039A  82F800C0          STRB.W  R12, [R2]
  0804039E  07F1300C          ADD.W   R12, R7, #0x30 ; '0'
  080403A2  06F801C0          STRB.W  R12, [R6,R1]
  080403A6  04FB1700          MLS.W   R0, R4, R7, R0
  080403AA  80B2              UXTH    R0, R0
  080403AC  0126              MOVS    R6, #1
loc_80403AE:
  ; XREF IN: 0x08040370(Code_Near_Jump), 0x08040392(Code_Near_Jump)
  080403AE  5B1C              ADDS    R3, R3, #1
  080403B0  94FBF5F4          SDIV.W  R4, R4, R5
  080403B4  A4B2              UXTH    R4, R4
  080403B6  042B              CMP     R3, #4
  080403B8  D7D3              BCC     loc_804036A  ; XREF OUT: 0x0804036A:loc_804036A
  080403BA  F0BC              POP     {R4-R7}
  080403BC  7047              BX      LR
