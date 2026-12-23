; ============================================================================
; Function: sub_FFF2B7B5
; Address:  0xFFF2B7B5 - 0xFFF2B7F1 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E636 (sub_FFF38DB3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2B47F (sub_FFF2B47F) [Code_Near_Call]
; ============================================================================

sub_FFF2B7B5:
  ; XREF IN: 0xFFF2E636(Code_Near_Call)
  FFF2B7B5  6E6A              pushm   r6-r10
  FFF2B7B7  5B11              movu.b  r1, r1
  FFF2B7B9  660A              mov.l   #0, r10
  FFF2B7BB  7551FF            cmp     #-1, r1
  FFF2B7BE  202E              beq.b   loc_FFF2B7EC  ; XREF OUT: 0xFFF2B7EC:loc_FFF2B7EC
  FFF2B7C0  EF15              mov.l   r1, r5
  FFF2B7C2  FB72F455F8FF      mov.l   #unk_FFF855F4, r7  ; XREF OUT: 0xFFF855F4:unk_FFF855F4
  FFF2B7C8  63C5              mul     #0Ch, r5
  FFF2B7CA  4B57              add     r5, r7
  FFF2B7CC  6609              mov.l   #0, r9
  FFF2B7CE  5876              movu.b  [r7], r6
  FFF2B7D0  6247              add     #4, r7
  FFF2B7D2  EF98              mov.l   r9, r8
  FFF2B7D4  2E14              bra.b   loc_FFF2B7E8  ; XREF OUT: 0xFFF2B7E8:loc_FFF2B7E8
loc_FFF2B7D6:
  ; XREF IN: 0xFFF2B7EA(Code_Near_Jump)
  FFF2B7D6  EC71              mov.l   [r7], r1
  FFF2B7D8  4B81              add     r8, r1
  FFF2B7DA  39A5FC            bsr.w   sub_FFF2B47F  ; XREF OUT: 0xFFF2B47F:sub_FFF2B47F
  FFF2B7DD  7551FF            cmp     #-1, r1
  FFF2B7E0  14                beq.s   loc_FFF2B7E4  ; XREF OUT: 0xFFF2B7E4:loc_FFF2B7E4
  FFF2B7E1  661A              mov.l   #1, r10
  FFF2B7E3  09                bra.s   loc_FFF2B7EC  ; XREF OUT: 0xFFF2B7EC:loc_FFF2B7EC
loc_FFF2B7E4:
  ; XREF IN: 0xFFF2B7E0(Code_Near_Jump)
  FFF2B7E4  6219              add     #1, r9
  FFF2B7E6  6238              add     #3, r8
loc_FFF2B7E8:
  ; XREF IN: 0xFFF2B7D4(Code_Near_Jump)
  FFF2B7E8  4769              cmp     r6, r9
  FFF2B7EA  29EC              blt.b   loc_FFF2B7D6  ; XREF OUT: 0xFFF2B7D6:loc_FFF2B7D6
loc_FFF2B7EC:
  ; XREF IN: 0xFFF2B7BE(Code_Near_Jump), 0xFFF2B7E3(Code_Near_Jump)
  FFF2B7EC  EFA1              mov.l   r10, r1
  FFF2B7EE  3F6A05            rtsd    #14h, r6-r10
