; ============================================================================
; Function: sub_FFF1EE9A
; Address:  0xFFF1EE9A - 0xFFF1EEB5 (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF359A8 (sub_FFF359A8) [Code_Near_Call]
; ============================================================================

sub_FFF1EE9A:
  ; XREF IN: 0xFFF1EE7C(Data_Offset)
  FFF1EE9A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EEA0  5A51E101          movu.b  1E1h[r5], r1
  FFF1EEA4  6614              mov.l   #1, r4
  FFF1EEA6  6633              mov.l   #3, r3
  FFF1EEA8  6602              mov.l   #0, r2
  FFF1EEAA  05B4BDFF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1EEAE  05FA6A01          bsr.a   sub_FFF359A8  ; XREF OUT: 0xFFF359A8:sub_FFF359A8
  FFF1EEB2  6601              mov.l   #0, r1
  FFF1EEB4  02                rts
