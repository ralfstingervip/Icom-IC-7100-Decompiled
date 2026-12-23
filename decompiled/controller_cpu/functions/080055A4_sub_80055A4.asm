; ============================================================================
; Function: sub_80055A4
; Address:  0x080055A4 - 0x08005606 (size=98 bytes, chunks=1)
; Callers (15):
;   <- 0x08004C38 (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004C5E (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004D0C (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004D22 (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004E24 (sub_8004D84) [Code_Near_Call]
;   <- 0x08004E4A (sub_8004D84) [Code_Near_Call]
;   <- 0x08004EF6 (sub_8004D84) [Code_Near_Call]
;   <- 0x08004F0C (sub_8004D84) [Code_Near_Call]
;   <- 0x08004F98 (sub_8004F70) [Code_Near_Call]
;   <- 0x080051B2 (sub_80050A6) [Code_Near_Call]
;   <- 0x080051D8 (sub_80050A6) [Code_Near_Call]
;   <- 0x0800534C (sub_80050A6) [Code_Near_Call]
;   <- 0x08005360 (sub_80050A6) [Code_Near_Call]
;   <- 0x0802FE56 (sub_802FD98) [Code_Near_Call]
;   <- 0x0802FF3E (sub_802FD98) [Code_Near_Call]
; ============================================================================

sub_80055A4:
  ; XREF IN: 0x08004C38(Code_Near_Call), 0x08004C5E(Code_Near_Call), 0x08004D0C(Code_Near_Call), 0x08004D22(Code_Near_Call), 0x08004E24(Code_Near_Call), 0x08004E4A(Code_Near_Call), 0x08004EF6(Code_Near_Call), 0x08004F0C(Code_Near_Call), ... (+7)
  080055A4  10B4              PUSH    {R4}
  080055A6  0C29              CMP     R1, #0xC
  080055A8  28BF              IT CS
  080055AA  0421              MOVCS   R1, #4
  080055AC  0FF25804          ADR.W   R4, unk_8005608  ; XREF OUT: 0x08005608:unk_8005608
  080055B0  04EBC101          ADD.W   R1, R4, R1,LSL#3
  080055B4  8C79              LDRB    R4, [R1,#6]
  080055B6  1C70              STRB    R4, [R3]
  080055B8  0B68              LDR     R3, [R1]
  080055BA  93B1              CBZ     R3, loc_80055E2  ; XREF OUT: 0x080055E2:loc_80055E2
  080055BC  0024              MOVS    R4, #0
  080055BE  8988              LDRH    R1, [R1,#4]
  080055C0  8A42              CMP     R2, R1
  080055C2  03D2              BCS     loc_80055CC  ; XREF OUT: 0x080055CC:loc_80055CC
  080055C4  03EBC201          ADD.W   R1, R3, R2,LSL#3
  080055C8  4968              LDR     R1, [R1,#4]
  080055CA  09B9              CBNZ    R1, loc_80055D0  ; XREF OUT: 0x080055D0:loc_80055D0
loc_80055CC:
  ; XREF IN: 0x080055C2(Code_Near_Jump)
  080055CC  0022              MOVS    R2, #0
  080055CE  0124              MOVS    R4, #1
loc_80055D0:
  ; XREF IN: 0x080055CA(Code_Near_Jump)
  080055D0  03EBC201          ADD.W   R1, R3, R2,LSL#3
  080055D4  D1E90023          LDRD.W  R2, R3, [R1]
  080055D8  C0E90023          STRD.W  R2, R3, [R0]
  080055DC  8CB1              CBZ     R4, loc_8005602  ; XREF OUT: 0x08005602:loc_8005602
  080055DE  0021              MOVS    R1, #0
  080055E0  0EE0              B       loc_8005600  ; XREF OUT: 0x08005600:loc_8005600
loc_80055E2:
  ; XREF IN: 0x080055BA(Code_Near_Jump)
  080055E2  0C21              MOVS    R1, #0xC
  080055E4  0170              STRB    R1, [R0]
  080055E6  0221              MOVS    R1, #2
  080055E8  4170              STRB    R1, [R0,#1]
  080055EA  41F62931          MOVW    R1, #0x1B29
  080055EE  8A42              CMP     R2, R1
  080055F0  2FBF              ITEEE CS
  080055F2  0021              MOVCS   R1, #0
  080055F4  02EB4201          ADDCC.W R1, R2, R2,LSL#1
  080055F8  0FF26C02          ADRCC.W R2, unk_8005668  ; XREF OUT: 0x08005668:unk_8005668
  080055FC  02EBC101          ADDCC.W R1, R2, R1,LSL#3
loc_8005600:
  ; XREF IN: 0x080055E0(Code_Near_Jump)
  08005600  4160              STR     R1, [R0,#4]
loc_8005602:
  ; XREF IN: 0x080055DC(Code_Near_Jump)
  08005602  10BC              POP     {R4}
  08005604  7047              BX      LR
