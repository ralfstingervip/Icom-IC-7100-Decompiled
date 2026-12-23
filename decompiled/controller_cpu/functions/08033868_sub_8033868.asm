; ============================================================================
; Function: sub_8033868
; Address:  0x08033868 - 0x0803387A (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0x080319EE (sub_8031886) [Code_Near_Call]
;   <- 0x08031A92 (App_TIM5_IRQHandler) [Code_Near_Jump]
; ============================================================================

sub_8033868:
  ; XREF IN: 0x080319EE(Code_Near_Call), 0x08031A92(Code_Near_Jump)
  08033868  0029              CMP     R1, #0
  0803386A  8168              LDR     R1, [R0,#8]
  0803386C  14BF              ITE NE
  0803386E  41F4A001          ORRNE.W R1, R1, #0x500000
  08033872  21F4A001          BICEQ.W R1, R1, #0x500000
  08033876  8160              STR     R1, [R0,#8]
  08033878  7047              BX      LR
