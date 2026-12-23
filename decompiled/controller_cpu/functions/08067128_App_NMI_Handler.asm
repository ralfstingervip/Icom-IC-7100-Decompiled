; ============================================================================
; Function: App_NMI_Handler
; Address:  0x08067128 - 0x0806712A (size=2 bytes, chunks=1)
; ============================================================================

App_NMI_Handler:
  ; XREF IN: 0x08067128(Code_Near_Jump), 0x08004008(Data_Offset)
  08067128  FEE7              B       App_NMI_Handler  ; XREF OUT: 0x08067128:App_NMI_Handler
