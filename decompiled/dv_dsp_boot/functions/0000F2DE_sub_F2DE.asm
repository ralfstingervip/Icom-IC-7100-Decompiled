; ============================================================================
; Function: sub_F2DE
; Address:  0x0000F2DE - 0x0000F2F1 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F174 (sub_F135) [Code_Near_Call]
; ============================================================================

sub_F2DE:
  ; XREF IN: 0x0000F174(Code_Near_Call)
  0000F2DE  5016              psh     AC1
  0000F2E0  2304              || mov AC0, T0
  0000F2E2  D30000            mpym    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0000F2E5  5842              mac     AC1, T0, AC0, AC1
  0000F2E7  D3000C            mpymu   IER0, T0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0000F2EA  101310            add     AC1 << #16, AC0
  0000F2ED  4F01              || aadd #1, SP
  0000F2EF  4804              ret
