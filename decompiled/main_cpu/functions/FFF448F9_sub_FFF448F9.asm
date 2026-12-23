; ============================================================================
; Function: sub_FFF448F9
; Address:  0xFFF448F9 - 0xFFF4490E (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF448A8 (sub_FFF448A2) [Code_Near_Jump]
; ============================================================================

sub_FFF448F9:
  ; XREF IN: 0xFFF448A8(Code_Near_Jump)
  FFF448F9  FB52CCDB0000      mov.l   #byte_DBCC, r5  ; XREF OUT: 0x0000DBCC:byte_DBCC
  FFF448FF  F05E              bclr    #6, [r5].b
  FFF44901  FB4270370000      mov.l   #byte_3770, r4  ; XREF OUT: 0x00003770:byte_3770
  FFF44907  F05F              bclr    #7, [r5].b
  FFF44909  F849EE02          mov.w   #2EEh, [r4]
  FFF4490D  02                rts
