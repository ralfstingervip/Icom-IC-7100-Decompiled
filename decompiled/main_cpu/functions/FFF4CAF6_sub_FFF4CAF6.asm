; ============================================================================
; Function: sub_FFF4CAF6
; Address:  0xFFF4CAF6 - 0xFFF4CB17 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EFA6 (sub_FFF3EF7E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4C9E2 (sub_FFF4C9E2) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
; ============================================================================

sub_FFF4CAF6:
  ; XREF IN: 0xFFF3EFA6(Code_Near_Call)
  FFF4CAF6  7EA6              push.l  r6
  FFF4CAF8  39EAFE            bsr.w   sub_FFF4C9E2  ; XREF OUT: 0xFFF4C9E2:sub_FFF4C9E2
  FFF4CAFB  EF16              mov.l   r1, r6
  FFF4CAFD  6101              cmp     #0, r1
  FFF4CAFF  2113              bne.b   loc_FFF4CB12  ; XREF OUT: 0xFFF4CB12:loc_FFF4CB12
  FFF4CB01  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4CB07  5A45B105          movu.b  5B1h[r4], r5
  FFF4CB0B  6105              cmp     #0, r5
  FFF4CB0D  15                beq.s   loc_FFF4CB12  ; XREF OUT: 0xFFF4CB12:loc_FFF4CB12
  FFF4CB0E  05B324FF          bsr.a   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
loc_FFF4CB12:
  ; XREF IN: 0xFFF4CAFF(Code_Near_Jump), 0xFFF4CB0D(Code_Near_Jump)
  FFF4CB12  EF61              mov.l   r6, r1
  FFF4CB14  3F6601            rtsd    #4, r6-r6
