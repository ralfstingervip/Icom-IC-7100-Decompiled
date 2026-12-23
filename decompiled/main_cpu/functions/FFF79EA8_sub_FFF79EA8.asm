; ============================================================================
; Function: sub_FFF79EA8
; Address:  0xFFF79EA8 - 0xFFF79ECF (size=39 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF768C6 (sub_FFF76841) [Code_Near_Call]
;   <- 0xFFF76931 (sub_FFF76841) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF79E2E (sub_FFF79E2E) [Code_Near_Call]
; ============================================================================

sub_FFF79EA8:
  ; XREF IN: 0xFFF768C6(Code_Near_Call), 0xFFF76931(Code_Near_Call)
  FFF79EA8  6E67              pushm   r6-r7
  FFF79EAA  EF17              mov.l   r1, r7
  FFF79EAC  EF21              mov.l   r2, r1
  FFF79EAE  EF26              mov.l   r2, r6
  FFF79EB0  397EFF            bsr.w   sub_FFF79E2E  ; XREF OUT: 0xFFF79E2E:sub_FFF79E2E
  FFF79EB3  6101              cmp     #0, r1
  FFF79EB5  18                bne.s   loc_FFF79EBD  ; XREF OUT: 0xFFF79EBD:loc_FFF79EBD
  FFF79EB6  FB1AFAB9          mov.l   #-4606h, r1
  FFF79EBA  3F6702            rtsd    #8, r6-r7
loc_FFF79EBD:
  ; XREF IN: 0xFFF79EB5(Code_Near_Jump)
  FFF79EBD  A81D              mov.l   4[r1], r5
  FFF79EBF  FB1AE7B9          mov.l   #-4619h, r1
  FFF79EC3  6105              cmp     #0, r5
  FFF79EC5  17                beq.s   loc_FFF79ECC  ; XREF OUT: 0xFFF79ECC:loc_FFF79ECC
  FFF79EC6  EF71              mov.l   r7, r1
  FFF79EC8  EF62              mov.l   r6, r2
  FFF79ECA  7F15              jsr     r5
loc_FFF79ECC:
  ; XREF IN: 0xFFF79EC5(Code_Near_Jump)
  FFF79ECC  3F6702            rtsd    #8, r6-r7
