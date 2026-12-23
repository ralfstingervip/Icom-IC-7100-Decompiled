; ============================================================================
; Function: sub_FFF23449
; Address:  0xFFF23449 - 0xFFF23457 (size=14 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2AAC9 (sub_FFF2AAC9) [Code_Near_Call]
; ============================================================================

sub_FFF23449:
  ; XREF IN: 0xFFF23438(Data_Offset)
  FFF23449  39DDED            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF2344C  6603              mov.l   #0, r3
  FFF2344E  6622              mov.l   #2, r2
  FFF23450  05797600          bsr.a   sub_FFF2AAC9  ; XREF OUT: 0xFFF2AAC9:sub_FFF2AAC9
  FFF23454  6601              mov.l   #0, r1
  FFF23456  02                rts
