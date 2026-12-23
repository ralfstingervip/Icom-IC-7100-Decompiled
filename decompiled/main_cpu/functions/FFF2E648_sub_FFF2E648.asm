; ============================================================================
; Function: sub_FFF2E648
; Address:  0xFFF2E648 - 0xFFF2E657 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2E657 (sub_FFF2E657) [Code_Near_Call]
; ============================================================================

sub_FFF2E648:
  ; XREF IN: 0xFFF38E13(Data_Offset)
  FFF2E648  7EA6              push.l  r6
  FFF2E64A  EF16              mov.l   r1, r6
  FFF2E64C  390B00            bsr.w   sub_FFF2E657  ; XREF OUT: 0xFFF2E657:sub_FFF2E657
  FFF2E64F  F86403            mov.b   #3, [r6]
  FFF2E652  6621              mov.l   #2, r1
  FFF2E654  3F6601            rtsd    #4, r6-r6
