; ============================================================================
; Function: App_Vec_023
; Address:  0x000042B6 - 0x000042D4 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0x0000405C (non-func) [Code_Near_Jump]
; ============================================================================

App_Vec_023:
  ; XREF IN: 0x0000405C(Code_Near_Jump), 0x0000405C(Data_Offset)
  000042B6  7A0100FF0521      mov.l   #dword_FF0521, er1  ; XREF OUT: 0x00FF0521:dword_FF0521
  000042BC  7D107210          bclr    #1, @er1  ; XREF OUT: 0x00FF0521:dword_FF0521
  000042C0  F801              mov.b   #1, r0l
  000042C2  6A88E1D5          mov.b   r0l, @0xFFFFE1D5:16  ; XREF OUT: 0xFFFFE1D5
  000042C6  6A3800FF05247210  bclr    #1, @dword_FF0521+3:32  ; XREF OUT: 0x00FF0524
  000042CE  7D107010          bset    #1, @er1  ; XREF OUT: 0x00FF0521:dword_FF0521
  000042D2  5470              rts
