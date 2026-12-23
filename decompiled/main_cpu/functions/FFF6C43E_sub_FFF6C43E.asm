; ============================================================================
; Function: sub_FFF6C43E
; Address:  0xFFF6C43E - 0xFFF6C45F (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C71A (sub_FFF6C663) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF6C43E:
  ; XREF IN: 0xFFF6C71A(Code_Near_Call)
  FFF6C43E  6602              mov.l   #0, r2
  FFF6C440  F50604            btst    #6, arg_0[sp].b
  FFF6C443  15                beq.s   loc_FFF6C448  ; XREF OUT: 0xFFF6C448:loc_FFF6C448
  FFF6C444  6632              mov.l   #3, r2
  FFF6C446  2E0E              bra.b   loc_FFF6C454  ; XREF OUT: 0xFFF6C454:loc_FFF6C454
loc_FFF6C448:
  ; XREF IN: 0xFFF6C443(Code_Near_Jump)
  FFF6C448  B105              movu.b  arg_0[sp], r5
  FFF6C44A  6475              and     #7, r5
  FFF6C44C  6115              cmp     #1, r5
  FFF6C44E  14                beq.s   loc_FFF6C452  ; XREF OUT: 0xFFF6C452:loc_FFF6C452
  FFF6C44F  6125              cmp     #2, r5
  FFF6C451  1B                bne.s   loc_FFF6C454  ; XREF OUT: 0xFFF6C454:loc_FFF6C454
loc_FFF6C452:
  ; XREF IN: 0xFFF6C44E(Code_Near_Jump)
  FFF6C452  EF52              mov.l   r5, r2
loc_FFF6C454:
  ; XREF IN: 0xFFF6C446(Code_Near_Jump), 0xFFF6C451(Code_Near_Jump)
  FFF6C454  FB32A87AF8FF      mov.l   #byte_FFF87AA8, r3; BE32 data -> 0xFFF9F35A  ; XREF OUT: 0xFFF87AA8:byte_FFF87AA8
  FFF6C45A  5B22              movu.b  r2, r2
  FFF6C45C  385CFB            bra.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
