; ============================================================================
; Function: sub_FFF37566
; Address:  0xFFF37566 - 0xFFF37575 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23A85 (sub_FFF23A85) [Code_Near_Call]
; ============================================================================

sub_FFF37566:
  ; XREF IN: 0xFFF23A85(Code_Near_Call)
  FFF37566  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3756C  ED4524            mov.l   90h[r4], r5
  FFF3756F  6105              cmp     #0, r5
  FFF37571  13                beq.s   loc_FFF37574  ; XREF OUT: 0xFFF37574:loc_FFF37574
  FFF37572  7F05              jmp     r5
loc_FFF37574:
  ; XREF IN: 0xFFF37571(Code_Near_Jump)
  FFF37574  02                rts
