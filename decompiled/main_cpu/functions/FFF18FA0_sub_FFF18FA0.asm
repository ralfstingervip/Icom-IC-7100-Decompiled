; ============================================================================
; Function: sub_FFF18FA0
; Address:  0xFFF18FA0 - 0xFFF18FC0 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18F9B (sub_FFF18F4B) [Code_Near_Call]
; ============================================================================

sub_FFF18FA0:
  ; XREF IN: 0xFFF18F9B(Code_Near_Call)
  FFF18FA0  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF18FA6  F451              btst    #1, [r5].b
  FFF18FA8  FCDB31            scne.l  r3
  FFF18FAB  FB22848D0000      mov.l   #byte_8D84, r2  ; XREF OUT: 0x00008D84:byte_8D84
  FFF18FB1  4423              cmp     [r2], r3
  FFF18FB3  200C              beq.b   loc_FFF18FBF  ; XREF OUT: 0xFFF18FBF:loc_FFF18FBF
  FFF18FB5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF18FBB  F056              bset    #6, [r5].b
  FFF18FBD  C323              mov.b   r3, [r2]
loc_FFF18FBF:
  ; XREF IN: 0xFFF18FB3(Code_Near_Jump)
  FFF18FBF  02                rts
