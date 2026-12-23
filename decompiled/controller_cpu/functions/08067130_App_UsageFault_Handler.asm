; ============================================================================
; Function: App_UsageFault_Handler
; Address:  0x08067130 - 0x08067132 (size=2 bytes, chunks=1)
; ============================================================================

App_UsageFault_Handler:
  ; XREF IN: 0x08067130(Code_Near_Jump), 0x08004018(Data_Offset)
  08067130  FEE7              B       App_UsageFault_Handler  ; XREF OUT: 0x08067130:App_UsageFault_Handler
