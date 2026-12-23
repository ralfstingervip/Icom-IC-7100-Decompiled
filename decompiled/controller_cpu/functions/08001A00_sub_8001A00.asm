; ============================================================================
; Function: sub_8001A00
; Address:  0x08001A00 - 0x08001A30 (size=48 bytes, chunks=1)
; Callers (4):
;   <- 0x080328FE (sub_80328C4) [Code_Near_Call]
;   <- 0x080329D8 (sub_8032960) [Code_Near_Call]
;   <- 0x08032B7E (sub_8032B38) [Code_Near_Call]
;   <- 0x08032D0C (App_USART3_IRQHandler) [Code_Near_Jump]
; ============================================================================

sub_8001A00:
  ; XREF IN: 0x080328FE(Code_Near_Call), 0x080329D8(Code_Near_Call), 0x08032B7E(Code_Near_Call), 0x08032D0C(Code_Near_Jump)
  08001A00  0B06              LSLS    R3, R1, #0x18
  08001A02  5B0F              LSRS    R3, R3, #0x1D
  08001A04  4FF0010C          MOV.W   R12, #1
  08001A08  01F01F01          AND.W   R1, R1, #0x1F
  08001A0C  0CFA01F1          LSL.W   R1, R12, R1
  08001A10  012B              CMP     R3, #1
  08001A12  08BF              IT EQ
  08001A14  0C30              ADDEQ   R0, #0xC
  08001A16  03D0              BEQ     loc_8001A20  ; XREF OUT: 0x08001A20:loc_8001A20
  08001A18  022B              CMP     R3, #2
  08001A1A  0CBF              ITE EQ
  08001A1C  1030              ADDEQ   R0, #0x10
  08001A1E  1430              ADDNE   R0, #0x14
loc_8001A20:
  ; XREF IN: 0x08001A16(Code_Near_Jump)
  08001A20  002A              CMP     R2, #0
  08001A22  0268              LDR     R2, [R0]
  08001A24  14BF              ITE NE
  08001A26  1143              ORRNE   R1, R2
  08001A28  22EA0101          BICEQ.W R1, R2, R1
  08001A2C  0160              STR     R1, [R0]
  08001A2E  7047              BX      LR
