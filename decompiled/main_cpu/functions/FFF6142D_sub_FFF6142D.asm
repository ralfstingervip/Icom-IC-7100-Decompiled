; ============================================================================
; Function: sub_FFF6142D
; Address:  0xFFF6142D - 0xFFF61476 (size=73 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF5ED56 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F0C0 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F19A (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F28D (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F2BA (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF63358 (sub_FFF63319) [Code_Near_Call]
;   <- 0xFFF634F1 (sub_FFF634B1) [Code_Near_Call]
;   <- 0xFFF63670 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6369D (sub_FFF6357E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6129E (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF6142D:
  ; XREF IN: 0xFFF5ED56(Code_Near_Call), 0xFFF5F0C0(Code_Near_Call), 0xFFF5F19A(Code_Near_Call), 0xFFF5F28D(Code_Near_Call), 0xFFF5F2BA(Code_Near_Call), 0xFFF63358(Code_Near_Call), 0xFFF634F1(Code_Near_Call), 0xFFF63670(Code_Near_Call), ... (+1)
  FFF6142D  7100D0            add     #-30h, sp, sp
  FFF61430  590534            movu.b  30h+arg_0[sp], r5
  FFF61433  590F35            movu.b  30h+arg_1[sp], r15
  FFF61436  660E              mov.l   #0, r14
  FFF61438  F80608            mov.l   #8, 30h+var_30[sp]
  FFF6143B  E70E01            mov.l   r14, 30h+var_2C[sp]
  FFF6143E  A081              mov.l   r1, 30h+var_28[sp]
  FFF61440  A08A              mov.l   r2, 30h+var_24[sp]
  FFF61442  A103              mov.l   r3, 30h+var_20[sp]
  FFF61444  A10D              mov.l   r5, 30h+var_1C[sp]
  FFF61446  A184              mov.l   r4, 30h+var_18[sp]
  FFF61448  C70F1C            mov.b   r15, 30h+var_14[sp]
  FFF6144B  E70E08            mov.l   r14, 30h+var_10[sp]
  FFF6144E  610F              cmp     #0, r15
  FFF61450  10                beq.s   loc_FFF61458  ; XREF OUT: 0xFFF61458:loc_FFF61458
  FFF61451  F9020800000007    mov.l   #7000000h, 30h+var_10[sp]
loc_FFF61458:
  ; XREF IN: 0xFFF61450(Code_Near_Jump)
  FFF61458  AB85              mov.l   30h+arg_4[sp], r5
  FFF6145A  A20D              mov.l   r5, 30h+var_C[sp]
  FFF6145C  AB8D              mov.l   30h+arg_8[sp], r5
  FFF6145E  A285              mov.l   r5, 30h+var_8[sp]
  FFF61460  AC05              mov.l   30h+arg_C[sp], r5
  FFF61462  A28D              mov.l   r5, 30h+var_4[sp]
  FFF61464  7100D0            add     #-30h, sp, sp
  FFF61467  710230            add     #60h+var_30, sp, r2
  FFF6146A  EF01              mov.l   sp, r1
  FFF6146C  754330            mov.l   #30h, r3 ; '0'
  FFF6146F  7F8F              smovf
  FFF61471  392DFE            bsr.w   sub_FFF6129E  ; XREF OUT: 0xFFF6129E:sub_FFF6129E
  FFF61474  6718              rtsd    #18h
