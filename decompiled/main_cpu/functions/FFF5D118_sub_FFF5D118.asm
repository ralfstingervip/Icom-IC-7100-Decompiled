; ============================================================================
; Function: sub_FFF5D118
; Address:  0xFFF5D118 - 0xFFF5D14A (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F72C (sub_FFF5F6C0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
; ============================================================================

sub_FFF5D118:
  ; XREF IN: 0xFFF5F72C(Code_Near_Call)
  FFF5D118  7EA6              push.l  r6
  FFF5D11A  7100C4            add     #-3Ch, sp, sp
  FFF5D11D  EF16              mov.l   r1, r6
  FFF5D11F  EF01              mov.l   sp, r1
  FFF5D121  39D9FC            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D124  EF04              mov.l   sp, r4
  FFF5D126  710338            add     #3Ch+var_4, sp, r3
  FFF5D129  6612              mov.l   #1, r2
  FFF5D12B  EF61              mov.l   r6, r1
  FFF5D12D  393944            bsr.w   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF5D130  754246            mov.l   #46h, r2 ; 'F'
  FFF5D133  392BFE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5D136  6101              cmp     #0, r1
  FFF5D138  210F              bne.b   loc_FFF5D147  ; XREF OUT: 0xFFF5D147:loc_FFF5D147
  FFF5D13A  AB81              mov.l   3Ch+var_4[sp], r1
  FFF5D13C  6602              mov.l   #0, r2
  FFF5D13E  395044            bsr.w   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF5D141  754246            mov.l   #46h, r2 ; 'F'
  FFF5D144  391AFE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
loc_FFF5D147:
  ; XREF IN: 0xFFF5D138(Code_Near_Jump)
  FFF5D147  3F6610            rtsd    #40h, r6-r6
