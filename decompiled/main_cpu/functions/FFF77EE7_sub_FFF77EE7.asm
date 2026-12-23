; ============================================================================
; Function: sub_FFF77EE7
; Address:  0xFFF77EE7 - 0xFFF77F19 (size=50 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF73807 (sub_FFF737F4) [Code_Near_Call]
;   <- 0xFFF738FE (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF75669 (sub_FFF7563D) [Code_Near_Call]
;   <- 0xFFF788AB (sub_FFF78801) [Code_Near_Call]
;   <- 0xFFF78C15 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78E08 (sub_FFF60D5A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
; ============================================================================

sub_FFF77EE7:
  ; XREF IN: 0xFFF73807(Code_Near_Call), 0xFFF738FE(Code_Near_Call), 0xFFF75669(Code_Near_Call), 0xFFF788AB(Code_Near_Call), 0xFFF78C15(Code_Near_Call), 0xFFF78E08(Code_Near_Call)
  FFF77EE7  7EA6              push.l  r6
  FFF77EE9  6040              sub     #4, sp
  FFF77EEB  E11008            mov.l   20h[r1], 4+var_4[sp]
  FFF77EEE  EF16              mov.l   r1, r6
  FFF77EF0  EF01              mov.l   sp, r1
  FFF77EF2  05BF2600          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF77EF6  AB6D              mov.l   34h[r6], r5
  FFF77EF8  B8D4              movu.w  4[r5], r4
  FFF77EFA  7C14              btst    #1, r4
  FFF77EFC  2014              beq.b   loc_FFF77F10  ; XREF OUT: 0xFFF77F10:loc_FFF77F10
  FFF77EFE  EC04              mov.l   4+var_4[sp], r4
  FFF77F00  AA65              mov.l   20h[r6], r5
  FFF77F02  FB3E805101        mov.l   #byte_15180, r3  ; XREF OUT: 0x00015180:byte_15180
  FFF77F07  FC2334            div     r3, r4
  FFF77F0A  FC2335            div     r3, r5
  FFF77F0D  4754              cmp     r5, r4
  FFF77F0F  14                beq.s   loc_FFF77F13  ; XREF OUT: 0xFFF77F13:loc_FFF77F13
loc_FFF77F10:
  ; XREF IN: 0xFFF77EFC(Code_Near_Jump)
  FFF77F10  F16103            bset    #1, 3[r6].b
loc_FFF77F13:
  ; XREF IN: 0xFFF77F0F(Code_Near_Jump)
  FFF77F13  E40608            mov.l   4+var_4[sp], 20h[r6]
  FFF77F16  3F6602            rtsd    #8, r6-r6
