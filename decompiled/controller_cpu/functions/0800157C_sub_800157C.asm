; ============================================================================
; Function: sub_800157C
; Address:  0x0800157C - 0x080015B8 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0x0800160A (sub_80015B8) [Code_Near_Call]
; ============================================================================

sub_800157C:
  ; XREF IN: 0x0800160A(Code_Near_Call)
  0800157C  3A48              LDR     R0, =RCC_CR  ; XREF OUT: 0x08001668:off_8001668, 0x40021000:RCC_CR
  0800157E  0168              LDR     R1, [R0]  ; XREF OUT: 0x40021000:RCC_CR
  08001580  41F48031          ORR.W   R1, R1, #0x10000
  08001584  0160              STR     R1, [R0]  ; XREF OUT: 0x40021000:RCC_CR
loc_8001586:
  ; XREF IN: 0x0800158A(Code_Near_Jump)
  08001586  0168              LDR     R1, [R0]  ; XREF OUT: 0x40021000:RCC_CR
  08001588  8903              LSLS    R1, R1, #0xE
  0800158A  FCD5              BPL     loc_8001586  ; XREF OUT: 0x08001586:loc_8001586
  0800158C  4FF48031          MOV.W   R1, #0x10000
  08001590  4160              STR     R1, [R0,#(RCC_CFGR - 0x40021000)]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001592  0268              LDR     R2, [R0]  ; XREF OUT: 0x40021000:RCC_CR
  08001594  42F08072          ORR.W   R2, R2, #0x1000000
  08001598  0260              STR     R2, [R0]  ; XREF OUT: 0x40021000:RCC_CR
loc_800159A:
  ; XREF IN: 0x0800159E(Code_Near_Jump)
  0800159A  0268              LDR     R2, [R0]  ; XREF OUT: 0x40021000:RCC_CR
  0800159C  9201              LSLS    R2, R2, #6
  0800159E  FCD5              BPL     loc_800159A  ; XREF OUT: 0x0800159A:loc_800159A
  080015A0  4160              STR     R1, [R0,#(RCC_CFGR - 0x40021000)]  ; XREF OUT: 0x40021004:RCC_CFGR
  080015A2  3249              LDR     R1, =FLASH_ACR  ; XREF OUT: 0x0800166C:off_800166C, 0x40022000:FLASH_ACR
  080015A4  1222              MOVS    R2, #0x12
  080015A6  0A60              STR     R2, [R1]  ; XREF OUT: 0x40022000:FLASH_ACR
  080015A8  3149              LDR     R1, =0x10002  ; XREF OUT: 0x08001670:dword_8001670
  080015AA  4160              STR     R1, [R0,#(RCC_CFGR - 0x40021000)]  ; XREF OUT: 0x40021004:RCC_CFGR
loc_80015AC:
  ; XREF IN: 0x080015B4(Code_Near_Jump)
  080015AC  4168              LDR     R1, [R0,#(RCC_CFGR - 0x40021000)]  ; XREF OUT: 0x40021004:RCC_CFGR
  080015AE  01F00C01          AND.W   R1, R1, #0xC
  080015B2  0829              CMP     R1, #8
  080015B4  FAD1              BNE     loc_80015AC  ; XREF OUT: 0x080015AC:loc_80015AC
  080015B6  7047              BX      LR
