; ============================================================================
; Function: sub_FFF4D11F
; Address:  0xFFF4D11F - 0xFFF4D14F (size=48 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4D3B1 (sub_FFF4D399) [Code_Near_Call]
;   <- 0xFFF50D77 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50E8F (sub_FFF50E1C) [Code_Near_Call]
;   <- 0xFFF51BDC (sub_FFF51BA8) [Code_Near_Call]
;   <- 0xFFF51C2F (sub_FFF51C15) [Code_Near_Call]
;   <- 0xFFF51C80 (sub_FFF51C67) [Code_Near_Call]
;   <- 0xFFF51CFF (sub_FFF51CB3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
; ============================================================================

sub_FFF4D11F:
  ; XREF IN: 0xFFF4D3B1(Code_Near_Call), 0xFFF50D77(Code_Near_Call), 0xFFF50E8F(Code_Near_Call), 0xFFF51BDC(Code_Near_Call), 0xFFF51C2F(Code_Near_Call), 0xFFF51C80(Code_Near_Call), 0xFFF51CFF(Code_Near_Call)
  FFF4D11F  7EA6              push.l  r6
  FFF4D121  5F16              movu.w  r1, r6
  FFF4D123  5B22              movu.b  r2, r2
  FFF4D125  EF61              mov.l   r6, r1
  FFF4D127  6102              cmp     #0, r2
  FFF4D129  210C              bne.b   loc_FFF4D135  ; XREF OUT: 0xFFF4D135:loc_FFF4D135
  FFF4D12B  0522BC00          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF4D12F  6101              cmp     #0, r1
  FFF4D131  2119              bne.b   loc_FFF4D14A  ; XREF OUT: 0xFFF4D14A:loc_FFF4D14A
  FFF4D133  2E12              bra.b   loc_FFF4D145  ; XREF OUT: 0xFFF4D145:loc_FFF4D145
loc_FFF4D135:
  ; XREF IN: 0xFFF4D129(Code_Near_Jump)
  FFF4D135  054DBB00          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF4D139  6101              cmp     #0, r1
  FFF4D13B  12                beq.s   loc_FFF4D145  ; XREF OUT: 0xFFF4D145:loc_FFF4D145
  FFF4D13C  EF61              mov.l   r6, r1
  FFF4D13E  050FBC00          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF4D142  6101              cmp     #0, r1
  FFF4D144  1E                bne.s   loc_FFF4D14A  ; XREF OUT: 0xFFF4D14A:loc_FFF4D14A
loc_FFF4D145:
  ; XREF IN: 0xFFF4D133(Code_Near_Jump), 0xFFF4D13B(Code_Near_Jump)
  FFF4D145  6601              mov.l   #0, r1
  FFF4D147  3F6601            rtsd    #4, r6-r6
loc_FFF4D14A:
  ; XREF IN: 0xFFF4D131(Code_Near_Jump), 0xFFF4D144(Code_Near_Jump)
  FFF4D14A  6611              mov.l   #1, r1
  FFF4D14C  3F6601            rtsd    #4, r6-r6
