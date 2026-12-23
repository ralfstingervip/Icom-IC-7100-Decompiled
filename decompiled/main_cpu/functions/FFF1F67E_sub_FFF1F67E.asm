; ============================================================================
; Function: sub_FFF1F67E
; Address:  0xFFF1F67E - 0xFFF1F69A (size=28 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF1F67E:
  ; XREF IN: 0xFFF1F667(Data_Offset)
  FFF1F67E  05B6F201          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF1F682  0590F301          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF1F686  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF1F68C  3C4E00            mov.b   #0, 0Eh[r4]
  FFF1F68F  0569F801          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF1F693  0552FDFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF1F697  6631              mov.l   #3, r1
  FFF1F699  02                rts
