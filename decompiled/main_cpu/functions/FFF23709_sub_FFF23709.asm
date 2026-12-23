; ============================================================================
; Function: sub_FFF23709
; Address:  0xFFF23709 - 0xFFF23720 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23709:
  ; XREF IN: 0xFFF7F664(Data_Offset)
  FFF23709  FB222037F2FF      mov.l   #sub_FFF23720, r2  ; XREF OUT: 0xFFF23720:sub_FFF23720
  FFF2370F  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23715  6604              mov.l   #0, r4
  FFF23717  7543C8            mov.l   #-38h, r3
  FFF2371A  3936B5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2371D  6611              mov.l   #1, r1
  FFF2371F  02                rts
