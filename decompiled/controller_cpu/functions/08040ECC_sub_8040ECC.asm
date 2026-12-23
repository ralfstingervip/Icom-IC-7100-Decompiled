; ============================================================================
; Function: sub_8040ECC
; Address:  0x08040ECC - 0x08040EF6 (size=42 bytes, chunks=1)
; Callers (6):
;   <- 0x08037104 (sub_8036142) [Code_Near_Call]
;   <- 0x08037152 (sub_8036142) [Code_Near_Call]
;   <- 0x0803731E (sub_8036142) [Code_Near_Call]
;   <- 0x0803758C (sub_8036142) [Code_Near_Call]
;   <- 0x0803CBBE (sub_803CA42) [Code_Near_Call]
;   <- 0x08042134 (sub_80420DE) [Code_Near_Call]
; ============================================================================

sub_8040ECC:
  ; XREF IN: 0x08037104(Code_Near_Call), 0x08037152(Code_Near_Call), 0x0803731E(Code_Near_Call), 0x0803758C(Code_Near_Call), 0x0803CBBE(Code_Near_Call), 0x08042134(Code_Near_Call)
  08040ECC  01E0              B       loc_8040ED2  ; XREF OUT: 0x08040ED2:loc_8040ED2
loc_8040ECE:
  ; XREF IN: 0x08040EF0(Code_Near_Jump)
  08040ECE  491C              ADDS    R1, R1, #1
  08040ED0  521E              SUBS    R2, R2, #1
loc_8040ED2:
  ; XREF IN: 0x08040ECC(Code_Near_Jump)
  08040ED2  72B1              CBZ     R2, loc_8040EF2  ; XREF OUT: 0x08040EF2:loc_8040EF2
  08040ED4  0B78              LDRB    R3, [R1]
  08040ED6  90F800C0          LDRB.W  R12, [R0]
  08040EDA  9C45              CMP     R12, R3
  08040EDC  05D0              BEQ     loc_8040EEA  ; XREF OUT: 0x08040EEA:loc_8040EEA
  08040EDE  02D2              BCS     loc_8040EE6  ; XREF OUT: 0x08040EE6:loc_8040EE6
  08040EE0  4FF0FF30          MOV.W   R0, #0xFFFFFFFF
  08040EE4  7047              BX      LR
loc_8040EE6:
  ; XREF IN: 0x08040EDE(Code_Near_Jump)
  08040EE6  0120              MOVS    R0, #1
  08040EE8  7047              BX      LR
loc_8040EEA:
  ; XREF IN: 0x08040EDC(Code_Near_Jump)
  08040EEA  10F8013B          LDRB.W  R3, [R0],#1
  08040EEE  002B              CMP     R3, #0
  08040EF0  EDD1              BNE     loc_8040ECE  ; XREF OUT: 0x08040ECE:loc_8040ECE
loc_8040EF2:
  ; XREF IN: 0x08040ED2(Code_Near_Jump)
  08040EF2  0020              MOVS    R0, #0
  08040EF4  7047              BX      LR
