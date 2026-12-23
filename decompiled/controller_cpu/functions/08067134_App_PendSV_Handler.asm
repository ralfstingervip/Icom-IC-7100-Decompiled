; ============================================================================
; Function: App_PendSV_Handler
; Address:  0x08067134 - 0x08067136 (size=2 bytes, chunks=1)
; ============================================================================

App_PendSV_Handler:
  ; XREF IN: 0x08067134(Code_Near_Jump), 0x08004038(Data_Offset)
  08067134  FEE7              B       App_PendSV_Handler  ; XREF OUT: 0x08067134:App_PendSV_Handler
