; ============================================================================
; Function: sub_8001CDC
; Address:  0x08001CDC - 0x08001CEE (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0x0803189E (sub_8031886) [Code_Near_Call]
; ============================================================================

sub_8001CDC:
  ; XREF IN: 0x0803189E(Code_Near_Call)
  08001CDC  154A              LDR     R2, =RCC_APB2ENR  ; XREF OUT: 0x08001D34:off_8001D34, 0x40021018:RCC_APB2ENR
  08001CDE  0029              CMP     R1, #0
  08001CE0  1168              LDR     R1, [R2]  ; XREF OUT: 0x40021018:RCC_APB2ENR
  08001CE2  14BF              ITE NE
  08001CE4  0843              ORRNE   R0, R1
  08001CE6  21EA0000          BICEQ.W R0, R1, R0
  08001CEA  1060              STR     R0, [R2]  ; XREF OUT: 0x40021018:RCC_APB2ENR
  08001CEC  7047              BX      LR
