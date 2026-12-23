; ============================================================================
; Function: sub_FFF6BCCE
; Address:  0xFFF6BCCE - 0xFFF6BCEC (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6BD25 (sub_FFF6BCEC) [Code_Near_Call]
;   <- 0xFFF6BD33 (sub_FFF6BCEC) [Code_Near_Call]
;   <- 0xFFF6BD47 (sub_FFF6BD3E) [Code_Near_Call]
; ============================================================================

sub_FFF6BCCE:
  ; XREF IN: 0xFFF6BD25(Code_Near_Call), 0xFFF6BD33(Code_Near_Call), 0xFFF6BD47(Code_Near_Call)
  FFF6BCCE  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6BCD4  5A453101          movu.b  131h[r4], r5
  FFF6BCD8  FB326879F8FF      mov.l   #unk_FFF87968, r3  ; XREF OUT: 0xFFF87968:unk_FFF87968
  FFF6BCDE  FD745503          min     #3, r5
  FFF6BCE2  5B55              movu.b  r5, r5
  FFF6BCE4  FE6531            mov.l   [r5, r3], r1
  FFF6BCE7  7611E803          mul     #3E8h, r1
  FFF6BCEB  02                rts
