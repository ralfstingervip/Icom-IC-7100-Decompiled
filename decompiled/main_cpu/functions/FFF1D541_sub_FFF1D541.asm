; ============================================================================
; Function: sub_FFF1D541
; Address:  0xFFF1D541 - 0xFFF1D575 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B65D (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B83A (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1D541:
  ; XREF IN: 0xFFF1B65D(Code_Near_Call), 0xFFF1B83A(Code_Near_Call)
  FFF1D541  7100F0            add     #-10h, sp, sp
  FFF1D544  6605              mov.l   #0, r5
  FFF1D546  7351E0FF01        add     #1FFE0h, r5, r1
  FFF1D54B  EF02              mov.l   sp, r2
  FFF1D54D  4351              sub     r5, r1
  FFF1D54F  754310            mov.l   #10h, r3
  FFF1D552  055CA0FF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D556  EF02              mov.l   sp, r2
  FFF1D558  FB1288B4F9FF      mov.l   #unk_FFF9B488, r1  ; XREF OUT: 0xFFF9B488:unk_FFF9B488
  FFF1D55E  754310            mov.l   #10h, r3
  FFF1D561  059AE005          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D565  6101              cmp     #0, r1
  FFF1D567  2909              blt.b   loc_FFF1D570  ; XREF OUT: 0xFFF1D570:loc_FFF1D570
  FFF1D569  6101              cmp     #0, r1
  FFF1D56B  FCDB1A            scgt.l  r1
  FFF1D56E  6704              rtsd    #4
loc_FFF1D570:
  ; XREF IN: 0xFFF1D567(Code_Near_Jump)
  FFF1D570  FB16FF            mov.l   #-1, r1
  FFF1D573  6704              rtsd    #4
