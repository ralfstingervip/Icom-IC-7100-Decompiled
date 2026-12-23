; ============================================================================
; Function: sub_FFF1F1B1
; Address:  0xFFF1F1B1 - 0xFFF1F1C9 (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF1F114 (sub_FFF1F114) [Code_Near_Call]
; ============================================================================

sub_FFF1F1B1:
  ; XREF IN: 0xFFF1F198(Data_Offset)
  FFF1F1B1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F1B7  B1D1              movu.b  6[r5], r1
  FFF1F1B9  6614              mov.l   #1, r4
  FFF1F1BB  6623              mov.l   #2, r3
  FFF1F1BD  6602              mov.l   #0, r2
  FFF1F1BF  059FBAFF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F1C3  3951FF            bsr.w   sub_FFF1F114  ; XREF OUT: 0xFFF1F114:sub_FFF1F114
  FFF1F1C6  6601              mov.l   #0, r1
  FFF1F1C8  02                rts
