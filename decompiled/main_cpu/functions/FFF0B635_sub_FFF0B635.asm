; ============================================================================
; Function: sub_FFF0B635
; Address:  0xFFF0B635 - 0xFFF0B653 (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF214B1 (sub_FFF214B1) [Code_Near_Call]
; ============================================================================

sub_FFF0B635:
  ; XREF IN: 0xFFF7DA88(Data_Offset)
  FFF0B635  7EA6              push.l  r6
  FFF0B637  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0B63D  EF16              mov.l   r1, r6
  FFF0B63F  B251              movu.b  8[r5], r1
  FFF0B641  64F1              and     #0Fh, r1
  FFF0B643  05362E00          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0B647  056A5E01          bsr.a   sub_FFF214B1  ; XREF OUT: 0xFFF214B1:sub_FFF214B1
  FFF0B64B  C361              mov.b   r1, [r6]
  FFF0B64D  716101            add     #1, r6, r1
  FFF0B650  3F6601            rtsd    #4, r6-r6
