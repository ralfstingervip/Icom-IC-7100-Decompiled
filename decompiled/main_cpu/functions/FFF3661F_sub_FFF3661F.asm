; ============================================================================
; Function: sub_FFF3661F
; Address:  0xFFF3661F - 0xFFF36631 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C88C (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF3661F:
  ; XREF IN: 0xFFF1C88C(Code_Near_Call)
  FFF3661F  FB12A0C10000      mov.l   #byte_C1A0, r1  ; XREF OUT: 0x0000C1A0:byte_C1A0
  FFF36625  FB22BFC9F9FF      mov.l   #unk_FFF9C9BF, r2  ; XREF OUT: 0xFFF9C9BF:unk_FFF9C9BF
  FFF3662B  754312            mov.l   #12h, r3
  FFF3662E  7F8F              smovf
  FFF36630  02                rts
