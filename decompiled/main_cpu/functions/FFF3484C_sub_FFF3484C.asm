; ============================================================================
; Function: sub_FFF3484C
; Address:  0xFFF3484C - 0xFFF34860 (size=20 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF51487 (sub_FFF51487) [Code_Near_Call]
;   -> 0xFFF50ED5 (sub_FFF50ED5) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3484C:
  ; XREF IN: 0xFFF7FD5C(Data_Offset)
  FFF3484C  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34852  5851              movu.b  [r5], r1
  FFF34854  0533CC01          bsr.a   sub_FFF51487  ; XREF OUT: 0xFFF51487:sub_FFF51487
  FFF34858  057DC601          bsr.a   sub_FFF50ED5  ; XREF OUT: 0xFFF50ED5:sub_FFF50ED5
  FFF3485C  04137700          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
