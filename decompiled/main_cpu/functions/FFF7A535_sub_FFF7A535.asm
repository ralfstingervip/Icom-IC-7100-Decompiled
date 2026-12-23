; ============================================================================
; Function: sub_FFF7A535
; Address:  0xFFF7A535 - 0xFFF7A54B (size=22 bytes, chunks=1)
; Callers (34):
;   <- 0xFFF76EC8 (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF76ECE (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF76F03 (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF76F09 (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF76F48 (sub_FFF76F3C) [Code_Near_Call]
;   <- 0xFFF76F6C (sub_FFF76F5E) [Code_Near_Call]
;   <- 0xFFF76F9A (sub_FFF76F8C) [Code_Near_Call]
;   <- 0xFFF779E8 (sub_FFF77924) [Code_Near_Call]
;   <- 0xFFF77AEE (sub_FFF77A28) [Code_Near_Call]
;   <- 0xFFF77BF8 (sub_FFF77B49) [Code_Near_Call]
;   <- 0xFFF7811B (sub_FFF78105) [Code_Near_Call]
;   <- 0xFFF78158 (sub_FFF78142) [Code_Near_Call]
;   <- 0xFFF78200 (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF782D0 (sub_FFF782BC) [Code_Near_Call]
;   <- 0xFFF783E0 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF7866E (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF78AF7 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78CB0 (sub_FFF78C7E) [Code_Near_Call]
;   <- 0xFFF78D33 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E75 (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF78F6D (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF790CE (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF791CA (sub_FFF79182) [Code_Near_Call]
;   <- 0xFFF792A1 (sub_FFF61296) [Code_Near_Call]
;   <- 0xFFF792FD (sub_FFF792EB) [Code_Near_Call]
;   <- 0xFFF7933C (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF794AD (sub_FFF7949F) [Code_Near_Call]
;   <- 0xFFF79665 (sub_FFF79655) [Code_Near_Call]
;   <- 0xFFF79694 (sub_FFF79684) [Code_Near_Call]
;   <- 0xFFF796D3 (sub_FFF796BD) [Code_Near_Call]
;   <- 0xFFF79712 (sub_FFF796FC) [Code_Near_Call]
;   <- 0xFFF797DA (sub_FFF797BA) [Code_Near_Call]
;   <- 0xFFF798B2 (sub_FFF79885) [Code_Near_Call]
;   <- 0xFFF799F4 (sub_FFF799CF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
; ============================================================================

sub_FFF7A535:
  ; XREF IN: 0xFFF76EC8(Code_Near_Call), 0xFFF76ECE(Code_Near_Call), 0xFFF76F03(Code_Near_Call), 0xFFF76F09(Code_Near_Call), 0xFFF76F48(Code_Near_Call), 0xFFF76F6C(Code_Near_Call), 0xFFF76F9A(Code_Near_Call), 0xFFF779E8(Code_Near_Call), ... (+26)
  FFF7A535  7EA6              push.l  r6
  FFF7A537  5B11              movu.b  r1, r1
  FFF7A539  055361F8          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF7A53D  6606              mov.l   #0, r6
  FFF7A53F  6101              cmp     #0, r1
  FFF7A541  15                beq.s   loc_FFF7A546  ; XREF OUT: 0xFFF7A546:loc_FFF7A546
  FFF7A542  FB6AE8B9          mov.l   #-4618h, r6
loc_FFF7A546:
  ; XREF IN: 0xFFF7A541(Code_Near_Jump)
  FFF7A546  EF61              mov.l   r6, r1
  FFF7A548  3F6601            rtsd    #4, r6-r6
