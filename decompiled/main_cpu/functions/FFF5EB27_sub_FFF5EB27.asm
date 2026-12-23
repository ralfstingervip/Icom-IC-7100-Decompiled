; ============================================================================
; Function: sub_FFF5EB27
; Address:  0xFFF5EB27 - 0xFFF5EB40 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF62E9B (sub_FFF62DB2) [Code_Near_Call]
; ============================================================================

sub_FFF5EB27:
  ; XREF IN: 0xFFF62E9B(Code_Near_Call)
  FFF5EB27  FB523C690000      mov.l   #byte_693C, r5  ; XREF OUT: 0x0000693C:byte_693C
  FFF5EB2D  D351              mov.w   r1, [r5]
  FFF5EB2F  FB42C0140000      mov.l   #byte_14C0, r4  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5EB35  FB522C140000      mov.l   #byte_142C, r5  ; XREF OUT: 0x0000142C:byte_142C
  FFF5EB3B  E342              mov.l   r2, [r4]
  FFF5EB3D  E352              mov.l   r2, [r5]
  FFF5EB3F  02                rts
