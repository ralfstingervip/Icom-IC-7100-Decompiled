; ============================================================================
; Function: sub_FFF55848
; Address:  0xFFF55848 - 0xFFF5585A (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5585F (sub_FFF5585A) [Code_Near_Call]
; ============================================================================

sub_FFF55848:
  ; XREF IN: 0xFFF5585F(Code_Near_Call)
  FFF55848  5B11              movu.b  r1, r1
  FFF5584A  FB5290D3F8FF      mov.l   #unk_FFF8D390, r5  ; XREF OUT: 0xFFF8D390:unk_FFF8D390
  FFF55850  6C11              shll    #1, r1
  FFF55852  4B15              add     r1, r5
  FFF55854  5C51              movu.w  [r5], r1
  FFF55856  75313F            or      #3Fh, r1 ; '?'
  FFF55859  02                rts
