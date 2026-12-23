; ============================================================================
; Function: sub_FFF531A1
; Address:  0xFFF531A1 - 0xFFF531AF (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B614 (sub_FFF3B604) [Code_Near_Call]
;   <- 0xFFF53111 (sub_FFF5310F) [Code_Near_Call]
; ============================================================================

sub_FFF531A1:
  ; XREF IN: 0xFFF3B614(Code_Near_Call), 0xFFF53111(Code_Near_Call)
  FFF531A1  FB42E8EB0000      mov.l   #byte_EBE8, r4  ; XREF OUT: 0x0000EBE8:byte_EBE8
  FFF531A7  5841              movu.b  [r4], r1
  FFF531A9  414101            sub     1[r4], r1
  FFF531AC  5B11              movu.b  r1, r1
  FFF531AE  02                rts
