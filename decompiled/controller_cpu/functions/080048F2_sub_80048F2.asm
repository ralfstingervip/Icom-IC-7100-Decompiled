; ============================================================================
; Function: sub_80048F2
; Address:  0x080048F2 - 0x08004934 (size=66 bytes, chunks=1)
; Callers (9):
;   <- 0x08004C4C (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004CEA (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004E38 (sub_8004D84) [Code_Near_Call]
;   <- 0x08004ED4 (sub_8004D84) [Code_Near_Call]
;   <- 0x08004F7E (sub_8004F70) [Code_Near_Call]
;   <- 0x080051C6 (sub_80050A6) [Code_Near_Call]
;   <- 0x0800532A (sub_80050A6) [Code_Near_Call]
;   <- 0x0802FE46 (sub_802FD98) [Code_Near_Call]
;   <- 0x0802FF2E (sub_802FD98) [Code_Near_Call]
; ============================================================================

sub_80048F2:
  ; XREF IN: 0x08004C4C(Code_Near_Call), 0x08004CEA(Code_Near_Call), 0x08004E38(Code_Near_Call), 0x08004ED4(Code_Near_Call), 0x08004F7E(Code_Near_Call), 0x080051C6(Code_Near_Call), 0x0800532A(Code_Near_Call), 0x0802FE46(Code_Near_Call), ... (+1)
  080048F2  70B4              PUSH    {R4-R6}
  080048F4  0178              LDRB    R1, [R0]
  080048F6  4078              LDRB    R0, [R0,#1]
  080048F8  40EA0120          ORR.W   R0, R0, R1,LSL#8
  080048FC  0FF23401          ADR.W   R1, unk_8004934  ; XREF OUT: 0x08004934:unk_8004934
  08004900  6722              MOVS    R2, #0x67 ; 'g'
loc_8004902:
  ; XREF IN: 0x08004928(Code_Near_Jump)
  08004902  0B78              LDRB    R3, [R1]
  08004904  4C78              LDRB    R4, [R1,#1]
  08004906  44EA0323          ORR.W   R3, R4, R3,LSL#8
  0800490A  8D78              LDRB    R5, [R1,#2]
  0800490C  CE78              LDRB    R6, [R1,#3]
  0800490E  46EA0525          ORR.W   R5, R6, R5,LSL#8
  08004912  8542              CMP     R5, R0
  08004914  05D3              BCC     loc_8004922  ; XREF OUT: 0x08004922:loc_8004922
  08004916  9842              CMP     R0, R3
  08004918  07D3              BCC     loc_800492A  ; XREF OUT: 0x0800492A:loc_800492A
  0800491A  8988              LDRH    R1, [R1,#4]
  0800491C  4018              ADDS    R0, R0, R1
  0800491E  C01A              SUBS    R0, R0, R3
  08004920  05E0              B       loc_800492E  ; XREF OUT: 0x0800492E:loc_800492E
loc_8004922:
  ; XREF IN: 0x08004914(Code_Near_Jump)
  08004922  01F20601          ADDW    R1, R1, #6
  08004926  521E              SUBS    R2, R2, #1
  08004928  EBD1              BNE     loc_8004902  ; XREF OUT: 0x08004902:loc_8004902
loc_800492A:
  ; XREF IN: 0x08004918(Code_Near_Jump)
  0800492A  4FF6FF70          MOVW    R0, #0xFFFF
loc_800492E:
  ; XREF IN: 0x08004920(Code_Near_Jump)
  0800492E  80B2              UXTH    R0, R0
  08004930  70BC              POP     {R4-R6}
  08004932  7047              BX      LR
