; ============================================================================
; Function: App_MemManage_Handler
; Address:  0x0806712C - 0x0806712E (size=2 bytes, chunks=1)
; ============================================================================

App_MemManage_Handler:
  ; XREF IN: 0x0806712C(Code_Near_Jump), 0x08004010(Data_Offset)
  0806712C  FEE7              B       App_MemManage_Handler  ; XREF OUT: 0x0806712C:App_MemManage_Handler
