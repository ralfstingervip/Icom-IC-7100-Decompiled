; ============================================================================
; Function: sub_FFF58D7D
; Address:  0xFFF58D7D - 0xFFF58D9A (size=29 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4BD91 (sub_FFF4BD5F) [Code_Near_Call]
;   <- 0xFFF4BDC2 (sub_FFF4BD9F) [Code_Near_Call]
; ============================================================================

sub_FFF58D7D:
  ; XREF IN: 0xFFF4BD91(Code_Near_Call), 0xFFF4BDC2(Code_Near_Call)
  FFF58D7D  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF58D83  5F11              movu.w  r1, r1
  FFF58D85  FED145            movu.w  [r1, r4], r5
  FFF58D88  FB32764A0000      mov.l   #byte_4A76, r3  ; XREF OUT: 0x00004A76:byte_4A76
  FFF58D8E  6375              mul     #7, r5
  FFF58D90  FEC534            movu.b  [r5, r3], r4
  FFF58D93  75542A            cmp     #2Ah, r4 ; '*'
  FFF58D96  FCDB10            sceq.l  r1
  FFF58D99  02                rts
