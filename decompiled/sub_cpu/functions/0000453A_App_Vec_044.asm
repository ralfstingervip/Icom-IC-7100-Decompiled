; ============================================================================
; Function: App_Vec_044
; Address:  0x0000453A - 0x0000455C (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x000040B0 (non-func) [Code_Near_Jump]
; ============================================================================

App_Vec_044:
  ; XREF IN: 0x000040B0(Code_Near_Jump), 0x000040B0(Data_Offset)
  0000453A  7A0000FF055A      mov.l   #dword_FF055A, er0  ; XREF OUT: 0x00FF055A:dword_FF055A
  00004540  7D007220          bclr    #2, @er0  ; XREF OUT: 0x00FF055A:dword_FF055A
  00004544  7D007250          bclr    #5, @er0  ; XREF OUT: 0x00FF055A:dword_FF055A
  00004548  7FE17070          bset    #7, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  0000454C  6A3800FF00017270  bclr    #7, @dword_FF0001:32  ; XREF OUT: 0x00FF0001:dword_FF0001
  00004554  1888              sub.b   r0l, r0l
  00004556  6A88E285          mov.b   r0l, @0xFFFFE285:16  ; XREF OUT: 0xFFFFE285
  0000455A  5470              rts
