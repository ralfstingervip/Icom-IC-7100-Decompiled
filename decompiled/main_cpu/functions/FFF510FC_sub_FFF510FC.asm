; ============================================================================
; Function: sub_FFF510FC
; Address:  0xFFF510FC - 0xFFF51119 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3720A (sub_FFF37194) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF513B9 (sub_FFF513B9) [Code_Near_Call]
;   -> 0xFFF510EB (sub_FFF510EB) [Code_Near_Call]
;   -> 0xFFF51462 (sub_FFF51462) [Code_Near_Call]
; ============================================================================

sub_FFF510FC:
  ; XREF IN: 0xFFF3720A(Code_Near_Call)
  FFF510FC  7EA6              push.l  r6
  FFF510FE  39BB02            bsr.w   sub_FFF513B9  ; XREF OUT: 0xFFF513B9:sub_FFF513B9
  FFF51101  39EAFF            bsr.w   sub_FFF510EB  ; XREF OUT: 0xFFF510EB:sub_FFF510EB
  FFF51104  6606              mov.l   #0, r6
  FFF51106  7701FFFF00        cmp     #0FFFFh, r1
  FFF5110B  11                beq.s   loc_FFF51114  ; XREF OUT: 0xFFF51114:loc_FFF51114
  FFF5110C  395603            bsr.w   sub_FFF51462  ; XREF OUT: 0xFFF51462:sub_FFF51462
  FFF5110F  6131              cmp     #3, r1
  FFF51111  13                beq.s   loc_FFF51114  ; XREF OUT: 0xFFF51114:loc_FFF51114
  FFF51112  6686              mov.l   #8, r6
loc_FFF51114:
  ; XREF IN: 0xFFF5110B(Code_Near_Jump), 0xFFF51111(Code_Near_Jump)
  FFF51114  EF61              mov.l   r6, r1
  FFF51116  3F6601            rtsd    #4, r6-r6
