; ============================================================================
; Function: App_Vec_043
; Address:  0x00004522 - 0x0000453A (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x000040AC (non-func) [Code_Near_Jump]
; ============================================================================

App_Vec_043:
  ; XREF IN: 0x000040AC(Code_Near_Jump), 0x000040AC(Data_Offset)
  00004522  6A3800FF055C7270  bclr    #7, @dword_FF055A+2:32  ; XREF OUT: 0x00FF055C
  0000452A  7A0000FF055A      mov.l   #dword_FF055A, er0  ; XREF OUT: 0x00FF055A:dword_FF055A
  00004530  7D007270          bclr    #7, @er0  ; XREF OUT: 0x00FF055A:dword_FF055A
  00004534  7D007020          bset    #2, @er0  ; XREF OUT: 0x00FF055A:dword_FF055A
  00004538  5470              rts
