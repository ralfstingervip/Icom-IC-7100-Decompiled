; ============================================================================
; Function: sub_FFF4070B
; Address:  0xFFF4070B - 0xFFF4072C (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1881D (sub_FFF1876A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF408B3 (sub_FFF408B3) [Code_Near_Call]
;   -> 0xFFF406EF (sub_FFF406EF) [Code_Near_Call]
;   -> 0xFFF408D6 (sub_FFF408D6) [Code_Near_Call]
;   -> 0xFFF4068F (sub_FFF4068F) [Code_Near_Call]
; ============================================================================

sub_FFF4070B:
  ; XREF IN: 0xFFF1881D(Code_Near_Call)
  FFF4070B  7EA6              push.l  r6
  FFF4070D  5F16              movu.w  r1, r6
  FFF4070F  EF61              mov.l   r6, r1
  FFF40711  5B22              movu.b  r2, r2
  FFF40713  05A00100          bsr.a   sub_FFF408B3  ; XREF OUT: 0xFFF408B3:sub_FFF408B3
  FFF40717  6101              cmp     #0, r1
  FFF40719  2010              beq.b   loc_FFF40729  ; XREF OUT: 0xFFF40729:loc_FFF40729
  FFF4071B  39D4FF            bsr.w   sub_FFF406EF  ; XREF OUT: 0xFFF406EF:sub_FFF406EF
  FFF4071E  6612              mov.l   #1, r2
  FFF40720  EF61              mov.l   r6, r1
  FFF40722  05B40100          bsr.a   sub_FFF408D6  ; XREF OUT: 0xFFF408D6:sub_FFF408D6
  FFF40726  3969FF            bsr.w   sub_FFF4068F  ; XREF OUT: 0xFFF4068F:sub_FFF4068F
loc_FFF40729:
  ; XREF IN: 0xFFF40719(Code_Near_Jump)
  FFF40729  3F6601            rtsd    #4, r6-r6
