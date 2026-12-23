; ============================================================================
; Function: sub_FFF4498E
; Address:  0xFFF4498E - 0xFFF4499C (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3D677 (sub_FFF3D613) [Code_Near_Call]
;   <- 0xFFF6D98F (sub_FFF6D983) [Code_Near_Call]
; ============================================================================

sub_FFF4498E:
  ; XREF IN: 0xFFF3D677(Code_Near_Call), 0xFFF6D98F(Code_Near_Call)
  FFF4498E  FB42BFDB0000      mov.l   #byte_DBBF, r4  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF44994  5845              movu.b  [r4], r5
  FFF44996  6105              cmp     #0, r5
  FFF44998  FCDB11            scne.l  r1
  FFF4499B  02                rts
