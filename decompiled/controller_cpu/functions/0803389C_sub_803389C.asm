; ============================================================================
; Function: sub_803389C
; Address:  0x0803389C - 0x0803391C (size=128 bytes, chunks=1)
; Callers (7):
;   <- 0x0803192A (sub_8031886) [Code_Near_Call]
;   <- 0x08031936 (sub_8031886) [Code_Near_Call]
;   <- 0x08031942 (sub_8031886) [Code_Near_Call]
;   <- 0x0803194E (sub_8031886) [Code_Near_Call]
;   <- 0x0803195A (sub_8031886) [Code_Near_Call]
;   <- 0x08031966 (sub_8031886) [Code_Near_Call]
;   <- 0x08031972 (sub_8031886) [Code_Near_Call]
; ============================================================================

sub_803389C:
  ; XREF IN: 0x0803192A(Code_Near_Call), 0x08031936(Code_Near_Call), 0x08031942(Code_Near_Call), 0x0803194E(Code_Near_Call), 0x0803195A(Code_Near_Call), 0x08031966(Code_Near_Call), 0x08031972(Code_Near_Call)
  0803389C  70B4              PUSH    {R4-R6}
  0803389E  0724              MOVS    R4, #7
  080338A0  0A29              CMP     R1, #0xA
  080338A2  0BD3              BCC     loc_80338BC  ; XREF OUT: 0x080338BC:loc_80338BC
  080338A4  A1F10A05          SUB.W   R5, R1, #0xA
  080338A8  05EB4505          ADD.W   R5, R5, R5,LSL#1
  080338AC  C668              LDR     R6, [R0,#0xC]
  080338AE  AC40              LSLS    R4, R5
  080338B0  26EA0404          BIC.W   R4, R6, R4
  080338B4  AB40              LSLS    R3, R5
  080338B6  2343              ORRS    R3, R4
  080338B8  C360              STR     R3, [R0,#0xC]
  080338BA  08E0              B       loc_80338CE  ; XREF OUT: 0x080338CE:loc_80338CE
loc_80338BC:
  ; XREF IN: 0x080338A2(Code_Near_Jump)
  080338BC  01EB4105          ADD.W   R5, R1, R1,LSL#1
  080338C0  0669              LDR     R6, [R0,#0x10]
  080338C2  AC40              LSLS    R4, R5
  080338C4  26EA0404          BIC.W   R4, R6, R4
  080338C8  AB40              LSLS    R3, R5
  080338CA  2343              ORRS    R3, R4
  080338CC  0361              STR     R3, [R0,#0x10]
loc_80338CE:
  ; XREF IN: 0x080338BA(Code_Near_Jump)
  080338CE  1F23              MOVS    R3, #0x1F
  080338D0  072A              CMP     R2, #7
  080338D2  0AD2              BCS     loc_80338EA  ; XREF OUT: 0x080338EA:loc_80338EA
  080338D4  521E              SUBS    R2, R2, #1
  080338D6  02EB8202          ADD.W   R2, R2, R2,LSL#2
  080338DA  446B              LDR     R4, [R0,#0x34]
  080338DC  9340              LSLS    R3, R2
  080338DE  24EA0303          BIC.W   R3, R4, R3
  080338E2  9140              LSLS    R1, R2
  080338E4  1943              ORRS    R1, R3
  080338E6  4163              STR     R1, [R0,#0x34]
  080338E8  16E0              B       loc_8033918  ; XREF OUT: 0x08033918:loc_8033918
loc_80338EA:
  ; XREF IN: 0x080338D2(Code_Near_Jump)
  080338EA  0D2A              CMP     R2, #0xD
  080338EC  0AD2              BCS     loc_8033904  ; XREF OUT: 0x08033904:loc_8033904
  080338EE  D21F              SUBS    R2, R2, #7
  080338F0  02EB8202          ADD.W   R2, R2, R2,LSL#2
  080338F4  046B              LDR     R4, [R0,#0x30]
  080338F6  9340              LSLS    R3, R2
  080338F8  24EA0303          BIC.W   R3, R4, R3
  080338FC  9140              LSLS    R1, R2
  080338FE  1943              ORRS    R1, R3
  08033900  0163              STR     R1, [R0,#0x30]
  08033902  09E0              B       loc_8033918  ; XREF OUT: 0x08033918:loc_8033918
loc_8033904:
  ; XREF IN: 0x080338EC(Code_Near_Jump)
  08033904  0D3A              SUBS    R2, #0xD
  08033906  02EB8202          ADD.W   R2, R2, R2,LSL#2
  0803390A  C46A              LDR     R4, [R0,#0x2C]
  0803390C  9340              LSLS    R3, R2
  0803390E  24EA0303          BIC.W   R3, R4, R3
  08033912  9140              LSLS    R1, R2
  08033914  1943              ORRS    R1, R3
  08033916  C162              STR     R1, [R0,#0x2C]
loc_8033918:
  ; XREF IN: 0x080338E8(Code_Near_Jump), 0x08033902(Code_Near_Jump)
  08033918  70BC              POP     {R4-R6}
  0803391A  7047              BX      LR
