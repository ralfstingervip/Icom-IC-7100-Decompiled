; ============================================================================
; Function: sub_8045096
; Address:  0x08045096 - 0x080450C2 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0x08040C28 (sub_8040C28) [Code_Near_Jump]
; Callees (2):
;   -> 0x080450D0 (sub_80450D0) [Code_Near_Call]
;   -> 0x080450E4 (sub_80450E4) [Code_Near_Call]
; ============================================================================

sub_8045096:
  ; XREF IN: 0x08040C28(Code_Near_Jump)
  08045096  10B5              PUSH    {R4,LR}
  08045098  0A4C              LDR     R4, =SYST_CSR  ; XREF OUT: 0x080450C4:off_80450C4, 0xE000E010:SYST_CSR
  0804509A  0020              MOVS    R0, #0
  0804509C  2060              STR     R0, [R4]  ; XREF OUT: 0xE000E010:SYST_CSR
  0804509E  A060              STR     R0, [R4,#(SYST_CVR - 0xE000E010)]  ; XREF OUT: 0xE000E018:SYST_CVR
  080450A0  00F016F8          BL      sub_80450D0  ; XREF OUT: 0x080450D0:sub_80450D0
  080450A4  0948              LDR     R0, =SCB_SHPR3  ; XREF OUT: 0x080450CC:off_80450CC, 0xE000ED20:SCB_SHPR3
  080450A6  0168              LDR     R1, [R0]  ; XREF OUT: 0xE000ED20:SCB_SHPR3
  080450A8  0902              LSLS    R1, R1, #8
  080450AA  090A              LSRS    R1, R1, #8
  080450AC  41F07041          ORR.W   R1, R1, #0xF0000000
  080450B0  0160              STR     R1, [R0]  ; XREF OUT: 0xE000ED20:SCB_SHPR3
  080450B2  00F017F8          BL      sub_80450E4  ; XREF OUT: 0x080450E4:sub_80450E4
  080450B6  49F69710          MOVW    R0, #0x9997
  080450BA  6060              STR     R0, [R4,#(SYST_RVR - 0xE000E010)]  ; XREF OUT: 0xE000E014:SYST_RVR
  080450BC  0720              MOVS    R0, #7
  080450BE  2060              STR     R0, [R4]  ; XREF OUT: 0xE000E010:SYST_CSR
  080450C0  10BD              POP     {R4,PC}
