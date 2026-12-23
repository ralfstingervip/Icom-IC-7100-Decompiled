; ============================================================================
; Function: sub_200002AE
; Address:  0x200002AE - 0x200002B4 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0x2000023A (Loader_Main) [Code_Near_Jump]
; ============================================================================

sub_200002AE:
  200002AE  0848              LDR     R0, =Loader_EntryPtr  ; XREF OUT: 0x20000008:Loader_EntryPtr, 0x200002D0:off_200002D0
  200002B0  0068              LDR     R0, [R0]; Loader_Main  ; XREF OUT: 0x20000008:Loader_EntryPtr, 0x2000023B
  200002B2  C2E7              B       Loader_Main  ; XREF OUT: 0x2000023A:Loader_Main
