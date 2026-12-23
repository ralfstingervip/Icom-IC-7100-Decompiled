; ============================================================================
; Function: sub_FFF72771
; Address:  0xFFF72771 - 0xFFF727D7 (size=102 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF735E1 (sub_FFF7355F) [Code_Near_Call]
;   <- 0xFFF7386B (sub_FFF737F4) [Code_Near_Call]
;   <- 0xFFF739B0 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF73EBF (sub_FFF73E8F) [Code_Near_Call]
;   <- 0xFFF74901 (sub_FFF748B9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7271A (sub_FFF7271A) [Code_Near_Call]
; ============================================================================

sub_FFF72771:
  ; XREF IN: 0xFFF735E1(Code_Near_Call), 0xFFF7386B(Code_Near_Call), 0xFFF739B0(Code_Near_Call), 0xFFF73EBF(Code_Near_Call), 0xFFF74901(Code_Near_Call)
  FFF72771  6E68              pushm   r6-r8
  FFF72773  6040              sub     #4, sp
  FFF72775  AB1D              mov.l   34h[r1], r5
  FFF72777  EF38              mov.l   r3, r8
  FFF72779  AFD7              mov.l   78h[r5], r7
  FFF7277B  A915              mov.l   10h[r1], r5
  FFF7277D  EF26              mov.l   r2, r6
  FFF7277F  6105              cmp     #0, r5
  FFF72781  2112              bne.b   loc_FFF72793  ; XREF OUT: 0xFFF72793:loc_FFF72793
  FFF72783  06857624          cmp     90h[r7].l, r6
  FFF72787  2205              bgeu.b  loc_FFF7278C  ; XREF OUT: 0xFFF7278C:loc_FFF7278C
  FFF72789  EF65              mov.l   r6, r5
  FFF7278B  0C                bra.s   loc_FFF7278F  ; XREF OUT: 0xFFF7278F:loc_FFF7278F
loc_FFF7278C:
  ; XREF IN: 0xFFF72787(Code_Near_Jump)
  FFF7278C  FB56FF            mov.l   #-1, r5
loc_FFF7278F:
  ; XREF IN: 0xFFF7278B(Code_Near_Jump)
  FFF7278F  E385              mov.l   r5, [r8]
  FFF72791  2E3B              bra.b   loc_FFF727CC  ; XREF OUT: 0xFFF727CC:loc_FFF727CC
loc_FFF72793:
  ; XREF IN: 0xFFF72781(Code_Near_Jump)
  FFF72793  ED7520            mov.l   80h[r7], r5
  FFF72796  EF62              mov.l   r6, r2
  FFF72798  EF03              mov.l   sp, r3
  FFF7279A  FD6052            shlr    r5, r2
  FFF7279D  397DFF            bsr.w   sub_FFF7271A  ; XREF OUT: 0xFFF7271A:sub_FFF7271A
  FFF727A0  6101              cmp     #0, r1
  FFF727A2  212F              bne.b   loc_FFF727D1  ; XREF OUT: 0xFFF727D1:loc_FFF727D1
  FFF727A4  EC05              mov.l   4+var_4[sp], r5
  FFF727A6  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF727AC  1E                bne.s   loc_FFF727B2  ; XREF OUT: 0xFFF727B2:loc_FFF727B2
  FFF727AD  F886FF            mov.l   #-1, [r8]
  FFF727B0  2E1C              bra.b   loc_FFF727CC  ; XREF OUT: 0xFFF727CC:loc_FFF727CC
loc_FFF727B2:
  ; XREF IN: 0xFFF727AC(Code_Near_Jump)
  FFF727B2  ED7320            mov.l   80h[r7], r3
  FFF727B5  7154FE            add     #-2, r5, r4
  FFF727B8  FD6234            shll    r3, r4
  FFF727BB  6612              mov.l   #1, r2
  FFF727BD  06897424          add     90h[r7].l, r4
  FFF727C1  FD6232            shll    r3, r2
  FFF727C4  6012              sub     #1, r2
  FFF727C6  5326              and     r2, r6
  FFF727C8  4B64              add     r6, r4
  FFF727CA  E384              mov.l   r4, [r8]
loc_FFF727CC:
  ; XREF IN: 0xFFF72791(Code_Near_Jump), 0xFFF727B0(Code_Near_Jump)
  FFF727CC  6601              mov.l   #0, r1
  FFF727CE  3F6804            rtsd    #10h, r6-r8
loc_FFF727D1:
  ; XREF IN: 0xFFF727A2(Code_Near_Jump)
  FFF727D1  F886FF            mov.l   #-1, [r8]
  FFF727D4  3F6804            rtsd    #10h, r6-r8
