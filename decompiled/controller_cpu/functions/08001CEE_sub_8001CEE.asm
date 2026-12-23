; ============================================================================
; Function: sub_8001CEE
; Address:  0x08001CEE - 0x08001D00 (size=18 bytes, chunks=1)
; Callers (6):
;   <- 0x08001AFE (sub_8001AF4) [Code_Near_Call]
;   <- 0x08001BE6 (sub_8001BDC) [Code_Near_Call]
;   <- 0x080318A6 (sub_8031886) [Code_Near_Call]
;   <- 0x08032220 (sub_803217C) [Code_Near_Call]
;   <- 0x080325A8 (sub_80325A0) [Code_Near_Call]
;   <- 0x08066AE0 (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_8001CEE:
  ; XREF IN: 0x08001AFE(Code_Near_Call), 0x08001BE6(Code_Near_Call), 0x080318A6(Code_Near_Call), 0x08032220(Code_Near_Call), 0x080325A8(Code_Near_Call), 0x08066AE0(Code_Near_Call)
  08001CEE  124A              LDR     R2, =RCC_APB1ENR  ; XREF OUT: 0x08001D38:off_8001D38, 0x4002101C:RCC_APB1ENR
  08001CF0  0029              CMP     R1, #0
  08001CF2  1168              LDR     R1, [R2]  ; XREF OUT: 0x4002101C:RCC_APB1ENR
  08001CF4  14BF              ITE NE
  08001CF6  0843              ORRNE   R0, R1
  08001CF8  21EA0000          BICEQ.W R0, R1, R0
  08001CFC  1060              STR     R0, [R2]  ; XREF OUT: 0x4002101C:RCC_APB1ENR
  08001CFE  7047              BX      LR
