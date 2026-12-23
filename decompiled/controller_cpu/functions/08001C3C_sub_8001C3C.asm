; ============================================================================
; Function: sub_8001C3C
; Address:  0x08001C3C - 0x08001CCA (size=142 bytes, chunks=1)
; Callers (1):
;   <- 0x08001966 (sub_800192A) [Code_Near_Call]
; ============================================================================

sub_8001C3C:
  ; XREF IN: 0x08001966(Code_Near_Call)
  08001C3C  10B4              PUSH    {R4}
  08001C3E  3949              LDR     R1, =RCC_CFGR  ; XREF OUT: 0x08001D24:off_8001D24, 0x40021004:RCC_CFGR
  08001C40  0A68              LDR     R2, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C42  02F00C02          AND.W   R2, R2, #0xC
  08001C46  042A              CMP     R2, #4
  08001C48  02D0              BEQ     loc_8001C50  ; XREF OUT: 0x08001C50:loc_8001C50
  08001C4A  082A              CMP     R2, #8
  08001C4C  03D0              BEQ     loc_8001C56  ; XREF OUT: 0x08001C56:loc_8001C56
  08001C4E  14E0              B       loc_8001C7A  ; XREF OUT: 0x08001C7A:loc_8001C7A
loc_8001C50:
  ; XREF IN: 0x08001C48(Code_Near_Jump)
  08001C50  4FF41602          MOV.W   R2, #0x960000
  08001C54  12E0              B       loc_8001C7C  ; XREF OUT: 0x08001C7C:loc_8001C7C
loc_8001C56:
  ; XREF IN: 0x08001C4C(Code_Near_Jump)
  08001C56  0A68              LDR     R2, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C58  0B68              LDR     R3, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C5A  C2F38342          UBFX.W  R2, R2, #0x12, #4
  08001C5E  921C              ADDS    R2, R2, #2
  08001C60  DB03              LSLS    R3, R3, #0xF
  08001C62  58BF              IT PL
  08001C64  304B              LDRPL   R3, =0x3D0900  ; XREF OUT: 0x08001D28:dword_8001D28
  08001C66  06D5              BPL     loc_8001C76  ; XREF OUT: 0x08001C76:loc_8001C76
  08001C68  0B68              LDR     R3, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C6A  9B03              LSLS    R3, R3, #0xE
  08001C6C  4CBF              ITE MI
  08001C6E  4FF49603          MOVMI.W R3, #0x4B0000
  08001C72  4FF41603          MOVPL.W R3, #0x960000
loc_8001C76:
  ; XREF IN: 0x08001C66(Code_Near_Jump)
  08001C76  5A43              MULS    R2, R3
  08001C78  00E0              B       loc_8001C7C  ; XREF OUT: 0x08001C7C:loc_8001C7C
loc_8001C7A:
  ; XREF IN: 0x08001C4E(Code_Near_Jump)
  08001C7A  2C4A              LDR     R2, =0x7A1200  ; XREF OUT: 0x08001D2C:dword_8001D2C
loc_8001C7C:
  ; XREF IN: 0x08001C54(Code_Near_Jump), 0x08001C78(Code_Near_Jump)
  08001C7C  0260              STR     R2, [R0]
  08001C7E  0B68              LDR     R3, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C80  0FF2C002          ADR.W   R2, unk_8001D44  ; XREF OUT: 0x08001D44:unk_8001D44
  08001C84  0468              LDR     R4, [R0]
  08001C86  C3F30313          UBFX.W  R3, R3, #4, #4
  08001C8A  9B5C              LDRB    R3, [R3,R2]
  08001C8C  24FA03F3          LSR.W   R3, R4, R3
  08001C90  4360              STR     R3, [R0,#4]
  08001C92  0B68              LDR     R3, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C94  4468              LDR     R4, [R0,#4]
  08001C96  C3F30223          UBFX.W  R3, R3, #8, #3
  08001C9A  9B5C              LDRB    R3, [R3,R2]
  08001C9C  24FA03F3          LSR.W   R3, R4, R3
  08001CA0  8360              STR     R3, [R0,#8]
  08001CA2  0B68              LDR     R3, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001CA4  4468              LDR     R4, [R0,#4]
  08001CA6  C3F3C223          UBFX.W  R3, R3, #0xB, #3
  08001CAA  9A5C              LDRB    R2, [R3,R2]
  08001CAC  24FA02F2          LSR.W   R2, R4, R2
  08001CB0  C260              STR     R2, [R0,#0xC]
  08001CB2  0968              LDR     R1, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001CB4  C268              LDR     R2, [R0,#0xC]
  08001CB6  C1F38131          UBFX.W  R1, R1, #0xE, #2
  08001CBA  0FF29803          ADR.W   R3, sub_8001D54  ; XREF OUT: 0x08001D54:sub_8001D54
  08001CBE  C95C              LDRB    R1, [R1,R3]
  08001CC0  B2FBF1F1          UDIV.W  R1, R2, R1
  08001CC4  0161              STR     R1, [R0,#0x10]
  08001CC6  10BC              POP     {R4}
  08001CC8  7047              BX      LR
