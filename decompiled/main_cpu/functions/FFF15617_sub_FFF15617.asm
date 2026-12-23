; ============================================================================
; Function: sub_FFF15617
; Address:  0xFFF15617 - 0xFFF1565A (size=67 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF2D0A8 (sub_FFF2D084) [Code_Near_Call]
;   <- 0xFFF2D17D (sub_FFF2D13E) [Code_Near_Call]
;   <- 0xFFF2D25C (sub_FFF2D217) [Code_Near_Call]
;   <- 0xFFF2D2C4 (sub_FFF2D28F) [Code_Near_Call]
;   <- 0xFFF2D347 (sub_FFF2D2EF) [Code_Near_Call]
;   <- 0xFFF2D3AA (sub_FFF2D383) [Code_Near_Call]
;   <- 0xFFF2D3E1 (sub_FFF2D3B0) [Code_Near_Call]
;   <- 0xFFF2D464 (sub_FFF2D43A) [Code_Near_Call]
;   <- 0xFFF4C289 (sub_FFF4C198) [Code_Near_Call]
;   <- 0xFFF4C831 (sub_FFF4C817) [Code_Near_Call]
;   <- 0xFFF4C851 (sub_FFF4C837) [Code_Near_Call]
;   <- 0xFFF4DF8C (sub_FFF4DF5F) [Code_Near_Call]
;   <- 0xFFF5115B (sub_FFF51119) [Code_Near_Call]
;   <- 0xFFF514EB (sub_FFF514D1) [Code_Near_Call]
;   <- 0xFFF5150A (sub_FFF514F1) [Code_Near_Call]
;   <- 0xFFF51529 (sub_FFF51510) [Code_Near_Call]
;   <- 0xFFF51548 (sub_FFF5152F) [Code_Near_Call]
;   <- 0xFFF53EFA (sub_FFF53EE0) [Code_Near_Call]
;   <- 0xFFF53F19 (sub_FFF53F00) [Code_Near_Call]
;   <- 0xFFF553A1 (sub_FFF5537F) [Code_Near_Call]
;   <- 0xFFF553DB (sub_FFF553C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF157F5 (sub_FFF157F5) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Jump]
; ============================================================================

sub_FFF15617:
  ; XREF IN: 0xFFF2D0A8(Code_Near_Call), 0xFFF2D17D(Code_Near_Call), 0xFFF2D25C(Code_Near_Call), 0xFFF2D2C4(Code_Near_Call), 0xFFF2D347(Code_Near_Call), 0xFFF2D3AA(Code_Near_Call), 0xFFF2D3E1(Code_Near_Call), 0xFFF2D464(Code_Near_Call), ... (+13)
  FFF15617  6E6A              pushm   r6-r10
  FFF15619  EF38              mov.l   r3, r8
  FFF1561B  EF19              mov.l   r1, r9
  FFF1561D  EF2A              mov.l   r2, r10
  FFF1561F  EF47              mov.l   r4, r7
  FFF15621  B606              movu.b  arg_0[sp], r6
  FFF15623  05FE6701          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF15627  6101              cmp     #0, r1
  FFF15629  19                bne.s   loc_FFF15632  ; XREF OUT: 0xFFF15632:loc_FFF15632
  FFF1562A  6106              cmp     #0, r6
  FFF1562C  14                beq.s   loc_FFF15630  ; XREF OUT: 0xFFF15630:loc_FFF15630
  FFF1562D  6116              cmp     #1, r6
  FFF1562F  1B                bne.s   loc_FFF15632  ; XREF OUT: 0xFFF15632:loc_FFF15632
loc_FFF15630:
  ; XREF IN: 0xFFF1562C(Code_Near_Jump)
  FFF15630  6626              mov.l   #2, r6
loc_FFF15632:
  ; XREF IN: 0xFFF15629(Code_Near_Jump), 0xFFF1562F(Code_Near_Jump)
  FFF15632  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF15638  3C4200            mov.b   #0, 2[r4]
  FFF1563B  EF81              mov.l   r8, r1
  FFF1563D  5B72              movu.b  r7, r2
  FFF1563F  EF63              mov.l   r6, r3
  FFF15641  39B401            bsr.w   sub_FFF157F5  ; XREF OUT: 0xFFF157F5:sub_FFF157F5
  FFF15644  A98D              mov.l   arg_4[sp], r5
  FFF15646  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF1564C  C349              mov.b   r9, [r4]
  FFF1564E  C74A01            mov.b   r10, 1[r4]
  FFF15651  A04D              mov.l   r5, 4[r4]
  FFF15653  6611              mov.l   #1, r1
  FFF15655  6F6A              popm    r6-r10
  FFF15657  3830EF            bra.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
