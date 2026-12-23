; ============================================================================
; Function: sub_FFF3DC6A
; Address:  0xFFF3DC6A - 0xFFF3DC73 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06691 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF29342 (sub_FFF29342) [Code_Near_Call]
; ============================================================================

sub_FFF3DC6A:
  ; XREF IN: 0xFFF06691(Code_Near_Call), 0xFFF29342(Code_Near_Call)
  FFF3DC6A  FB42C3D90000      mov.l   #byte_D9C3, r4  ; XREF OUT: 0x0000D9C3:byte_D9C3
  FFF3DC70  5841              movu.b  [r4], r1
  FFF3DC72  02                rts
