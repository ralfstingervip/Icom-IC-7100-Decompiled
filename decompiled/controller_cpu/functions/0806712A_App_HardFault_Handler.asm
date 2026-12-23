; ============================================================================
; Function: App_HardFault_Handler
; Address:  0x0806712A - 0x0806712C (size=2 bytes, chunks=1)
; ============================================================================

App_HardFault_Handler:
  ; XREF IN: 0x0806712A(Code_Near_Jump), 0x0800400C(Data_Offset)
  0806712A  FEE7              B       App_HardFault_Handler  ; XREF OUT: 0x0806712A:App_HardFault_Handler
