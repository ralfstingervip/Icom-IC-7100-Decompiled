; ============================================================================
; Function: sub_FFF3509F
; Address:  0xFFF3509F - 0xFFF350B1 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6EE13 (sub_FFF6ED05) [Code_Near_Call]
; ============================================================================

sub_FFF3509F:
  ; XREF IN: 0xFFF6EE13(Code_Near_Call)
  FFF3509F  FB42C4B10000      mov.l   #byte_B1C4, r4  ; XREF OUT: 0x0000B1C4:byte_B1C4
  FFF350A5  5845              movu.b  [r4], r5
  FFF350A7  6105              cmp     #0, r5
  FFF350A9  1F                bne.s   loc_FFF350B0  ; XREF OUT: 0xFFF350B0:loc_FFF350B0
  FFF350AA  F84206000001      mov.l   #1000006h, [r4]
loc_FFF350B0:
  ; XREF IN: 0xFFF350A9(Code_Near_Jump)
  FFF350B0  02                rts
