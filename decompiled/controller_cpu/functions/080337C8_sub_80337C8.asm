; ============================================================================
; Function: sub_80337C8
; Address:  0x080337C8 - 0x08033808 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x0803191E (sub_8031886) [Code_Near_Call]
; ============================================================================

sub_80337C8:
  ; XREF IN: 0x0803191E(Code_Near_Call)
  080337C8  4268              LDR     R2, [R0,#4]
  080337CA  544B              LDR     R3, =0xFFF0FEFF  ; XREF OUT: 0x0803391C:dword_803391C
  080337CC  1A40              ANDS    R2, R3
  080337CE  0B68              LDR     R3, [R1]
  080337D0  1A43              ORRS    R2, R3
  080337D2  91F90430          LDRSB.W R3, [R1,#4]
  080337D6  42EA0322          ORR.W   R2, R2, R3,LSL#8
  080337DA  4260              STR     R2, [R0,#4]
  080337DC  8268              LDR     R2, [R0,#8]
  080337DE  504B              LDR     R3, =0xFFF1F7FD  ; XREF OUT: 0x08033920:dword_8033920
  080337E0  1A40              ANDS    R2, R3
  080337E2  CB68              LDR     R3, [R1,#0xC]
  080337E4  1A43              ORRS    R2, R3
  080337E6  8B68              LDR     R3, [R1,#8]
  080337E8  1A43              ORRS    R2, R3
  080337EA  91F90530          LDRSB.W R3, [R1,#5]
  080337EE  42EA4302          ORR.W   R2, R2, R3,LSL#1
  080337F2  8260              STR     R2, [R0,#8]
  080337F4  C26A              LDR     R2, [R0,#0x2C]
  080337F6  22F47002          BIC.W   R2, R2, #0xF00000
  080337FA  097C              LDRB    R1, [R1,#0x10]
  080337FC  491E              SUBS    R1, R1, #1
  080337FE  C9B2              UXTB    R1, R1
  08033800  42EA0151          ORR.W   R1, R2, R1,LSL#20
  08033804  C162              STR     R1, [R0,#0x2C]
  08033806  7047              BX      LR
