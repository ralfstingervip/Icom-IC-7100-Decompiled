; ============================================================================
; Function: App_BusFault_Handler
; Address:  0x0806712E - 0x08067130 (size=2 bytes, chunks=1)
; ============================================================================

App_BusFault_Handler:
  ; XREF IN: 0x0806712E(Code_Near_Jump), 0x08004014(Data_Offset)
  0806712E  FEE7              B       App_BusFault_Handler  ; XREF OUT: 0x0806712E:App_BusFault_Handler
