; ============================================================================
; Function: sub_FFF0E5D5
; Address:  0xFFF0E5D5 - 0xFFF0E601 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E675 (sub_FFF0E62F) [Code_Near_Call]
;   <- 0xFFF3E591 (sub_FFF3E55A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
;   -> 0xFFF0E5BE (sub_FFF0E5BE) [Code_Near_Call]
; ============================================================================

sub_FFF0E5D5:
  ; XREF IN: 0xFFF0E675(Code_Near_Call), 0xFFF3E591(Code_Near_Call)
  FFF0E5D5  6E67              pushm   r6-r7
  FFF0E5D7  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0E5DD  B14D              movu.b  5[r4], r5
  FFF0E5DF  EF17              mov.l   r1, r7
  FFF0E5E1  6616              mov.l   #1, r6
  FFF0E5E3  6602              mov.l   #0, r2
  FFF0E5E5  6135              cmp     #3, r5
  FFF0E5E7  1B                bne.s   loc_FFF0E5EA  ; XREF OUT: 0xFFF0E5EA:loc_FFF0E5EA
  FFF0E5E8  6612              mov.l   #1, r2
loc_FFF0E5EA:
  ; XREF IN: 0xFFF0E5E7(Code_Near_Jump)
  FFF0E5EA  EF71              mov.l   r7, r1
  FFF0E5EC  395CFF            bsr.w   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF0E5EF  7C71              btst    #7, r1
  FFF0E5F1  11                beq.s   loc_FFF0E5FA  ; XREF OUT: 0xFFF0E5FA:loc_FFF0E5FA
  FFF0E5F2  EF71              mov.l   r7, r1
  FFF0E5F4  39CAFF            bsr.w   sub_FFF0E5BE  ; XREF OUT: 0xFFF0E5BE:sub_FFF0E5BE
  FFF0E5F7  6101              cmp     #0, r1
  FFF0E5F9  1B                bne.s   loc_FFF0E5FC  ; XREF OUT: 0xFFF0E5FC:loc_FFF0E5FC
loc_FFF0E5FA:
  ; XREF IN: 0xFFF0E5F1(Code_Near_Jump)
  FFF0E5FA  6606              mov.l   #0, r6
loc_FFF0E5FC:
  ; XREF IN: 0xFFF0E5F9(Code_Near_Jump)
  FFF0E5FC  EF61              mov.l   r6, r1
  FFF0E5FE  3F6702            rtsd    #8, r6-r7
