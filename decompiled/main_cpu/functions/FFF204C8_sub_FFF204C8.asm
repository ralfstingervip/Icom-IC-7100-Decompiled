; ============================================================================
; Function: sub_FFF204C8
; Address:  0xFFF204C8 - 0xFFF204DA (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C878 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF204C8:
  ; XREF IN: 0xFFF1C878(Code_Near_Call)
  FFF204C8  FB2264B5F9FF      mov.l   #unk_FFF9B564, r2  ; XREF OUT: 0xFFF9B564:unk_FFF9B564
  FFF204CE  FB1215C10000      mov.l   #byte_C115, r1  ; XREF OUT: 0x0000C115:byte_C115
  FFF204D4  75432D            mov.l   #2Dh, r3 ; '-'
  FFF204D7  7F8F              smovf
  FFF204D9  02                rts
