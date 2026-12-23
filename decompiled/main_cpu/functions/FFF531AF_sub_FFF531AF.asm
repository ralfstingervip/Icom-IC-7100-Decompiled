; ============================================================================
; Function: sub_FFF531AF
; Address:  0xFFF531AF - 0xFFF531B9 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B604 (sub_FFF3B604) [Code_Near_Call]
; ============================================================================

sub_FFF531AF:
  ; XREF IN: 0xFFF3B604(Code_Near_Call)
  FFF531AF  FB4262EB0000      mov.l   #byte_EB62, r4  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF531B5  594185            movu.b  85h[r4], r1
  FFF531B8  02                rts
