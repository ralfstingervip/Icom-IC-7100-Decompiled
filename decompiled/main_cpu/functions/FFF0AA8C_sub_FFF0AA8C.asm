; ============================================================================
; Function: sub_FFF0AA8C
; Address:  0xFFF0AA8C - 0xFFF0AAB4 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0AB73 (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0B689 (sub_FFF0B675) [Code_Near_Jump]
; ============================================================================

sub_FFF0AA8C:
  ; XREF IN: 0xFFF0AB73(Code_Near_Call), 0xFFF0B689(Code_Near_Jump)
  FFF0AA8C  FDC435            shll    #4, r3, r5
  FFF0AA8F  4B45              add     r4, r5
  FFF0AA91  FD2015            mov.b   r5, [r1+]
  FFF0AA94  FB527C86F8FF      mov.l   #unk_FFF8867C, r5  ; XREF OUT: 0xFFF8867C:unk_FFF8867C
  FFF0AA9A  5B22              movu.b  r2, r2
  FFF0AA9C  FED254            movu.w  [r2, r5], r4
  FFF0AA9F  FDA345            shar    #3, r4, r5
  FFF0AAA2  6475              and     #7, r5
  FFF0AAA4  FDA643            shar    #6, r4, r3
  FFF0AAA7  6C45              shll    #4, r5
  FFF0AAA9  6474              and     #7, r4
  FFF0AAAB  FD2013            mov.b   r3, [r1+]
  FFF0AAAE  4B45              add     r4, r5
  FFF0AAB0  FD2015            mov.b   r5, [r1+]
  FFF0AAB3  02                rts
