; ============================================================================
; Function: sub_FFF34832
; Address:  0xFFF34832 - 0xFFF34846 (size=20 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF51487 (sub_FFF51487) [Code_Near_Call]
;   -> 0xFFF50ED5 (sub_FFF50ED5) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF34832:
  ; XREF IN: 0xFFF7FD50(Data_Offset)
  FFF34832  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34838  5851              movu.b  [r5], r1
  FFF3483A  054DCC01          bsr.a   sub_FFF51487  ; XREF OUT: 0xFFF51487:sub_FFF51487
  FFF3483E  0597C601          bsr.a   sub_FFF50ED5  ; XREF OUT: 0xFFF50ED5:sub_FFF50ED5
  FFF34842  042D7700          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
