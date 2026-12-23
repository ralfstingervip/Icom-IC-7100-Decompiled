; ============================================================================
; Function: sub_FFF080CC
; Address:  0xFFF080CC - 0xFFF080D7 (size=11 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
; ============================================================================

sub_FFF080CC:
  ; XREF IN: 0xFFF7D634(Data_Offset)
  FFF080CC  05BF2003          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF080D0  05D8E702          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF080D4  6601              mov.l   #0, r1
  FFF080D6  02                rts
