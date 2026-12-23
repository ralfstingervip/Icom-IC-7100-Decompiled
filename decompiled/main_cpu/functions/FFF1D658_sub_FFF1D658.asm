; ============================================================================
; Function: sub_FFF1D658
; Address:  0xFFF1D658 - 0xFFF1D6C8 (size=112 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0D524 (sub_FFF0D4F9) [Code_Near_Call]
;   <- 0xFFF1B66E (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B8EB (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1D658:
  ; XREF IN: 0xFFF0D524(Code_Near_Call), 0xFFF1B66E(Code_Near_Call), 0xFFF1B8EB(Code_Near_Call)
  FFF1D658  6E67              pushm   r6-r7
  FFF1D65A  7100EC            add     #-14h, sp, sp
  FFF1D65D  6604              mov.l   #0, r4
  FFF1D65F  EF17              mov.l   r1, r7
  FFF1D661  734190E301        add     #1E390h, r4, r1
  FFF1D666  EF02              mov.l   sp, r2
  FFF1D668  4341              sub     r4, r1
  FFF1D66A  754310            mov.l   #10h, r3
  FFF1D66D  05419FFF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D671  6101              cmp     #0, r1
  FFF1D673  2150              bne.b   loc_FFF1D6C3  ; XREF OUT: 0xFFF1D6C3:loc_FFF1D6C3
  FFF1D675  FB4204F2F7FF      mov.l   #byte_FFF7F204, r4; BE32 data -> 0xFFF9E339  ; XREF OUT: 0xFFF7F204:byte_FFF7F204
  FFF1D67B  EC41              mov.l   [r4], r1
  FFF1D67D  EF02              mov.l   sp, r2
  FFF1D67F  754310            mov.l   #10h, r3
  FFF1D682  0579DF05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D686  6101              cmp     #0, r1
  FFF1D688  FCDB51            scne.l  r5
  FFF1D68B  715600            add     #0, r5, r6
  FFF1D68E  212E              bne.b   loc_FFF1D6BC  ; XREF OUT: 0xFFF1D6BC:loc_FFF1D6BC
  FFF1D690  6605              mov.l   #0, r5
  FFF1D692  735185C301        add     #1C385h, r5, r1
  FFF1D697  6604              mov.l   #0, r4
  FFF1D699  710210            add     #14h+var_4, sp, r2
  FFF1D69C  4341              sub     r4, r1
  FFF1D69E  6613              mov.l   #1, r3
  FFF1D6A0  050E9FFF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D6A4  5B77              movu.b  r7, r7
  FFF1D6A6  B405              movu.b  14h+var_4[sp], r5
  FFF1D6A8  6107              cmp     #0, r7
  FFF1D6AA  210F              bne.b   loc_FFF1D6B9  ; XREF OUT: 0xFFF1D6B9:loc_FFF1D6B9
  FFF1D6AC  6125              cmp     #2, r5
  FFF1D6AE  1D                bne.s   loc_FFF1D6B3  ; XREF OUT: 0xFFF1D6B3:loc_FFF1D6B3
  FFF1D6AF  6606              mov.l   #0, r6
  FFF1D6B1  2E0D              bra.b   loc_FFF1D6BE  ; XREF OUT: 0xFFF1D6BE:loc_FFF1D6BE
loc_FFF1D6B3:
  ; XREF IN: 0xFFF1D6AE(Code_Near_Jump)
  FFF1D6B3  6115              cmp     #1, r5
  FFF1D6B5  1F                bne.s   loc_FFF1D6BC  ; XREF OUT: 0xFFF1D6BC:loc_FFF1D6BC
  FFF1D6B6  6626              mov.l   #2, r6
  FFF1D6B8  0E                bra.s   loc_FFF1D6BE  ; XREF OUT: 0xFFF1D6BE:loc_FFF1D6BE
loc_FFF1D6B9:
  ; XREF IN: 0xFFF1D6AA(Code_Near_Jump)
  FFF1D6B9  6125              cmp     #2, r5
  FFF1D6BB  13                beq.s   loc_FFF1D6BE  ; XREF OUT: 0xFFF1D6BE:loc_FFF1D6BE
loc_FFF1D6BC:
  ; XREF IN: 0xFFF1D68E(Code_Near_Jump), 0xFFF1D6B5(Code_Near_Jump)
  FFF1D6BC  6616              mov.l   #1, r6
loc_FFF1D6BE:
  ; XREF IN: 0xFFF1D6B1(Code_Near_Jump), 0xFFF1D6B8(Code_Near_Jump), 0xFFF1D6BB(Code_Near_Jump)
  FFF1D6BE  5B61              movu.b  r6, r1
  FFF1D6C0  3F6707            rtsd    #1Ch, r6-r7
loc_FFF1D6C3:
  ; XREF IN: 0xFFF1D673(Code_Near_Jump)
  FFF1D6C3  6611              mov.l   #1, r1
  FFF1D6C5  3F6707            rtsd    #1Ch, r6-r7
