; ============================================================================
; Function: sub_FFF4B9CE
; Address:  0xFFF4B9CE - 0xFFF4B9F6 (size=40 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF381E5 (sub_FFF381E3) [Code_Near_Jump]
;   <- 0xFFF4B66E (sub_FFF37ADE) [Code_Near_Call]
;   <- 0xFFF4B677 (sub_FFF37ADE) [Code_Near_Call]
;   <- 0xFFF4B680 (sub_FFF37ADE) [Code_Near_Call]
;   <- 0xFFF4B689 (sub_FFF37ADE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B8C0 (sub_FFF4B8C0) [Code_Near_Call]
; ============================================================================

sub_FFF4B9CE:
  ; XREF IN: 0xFFF381E5(Code_Near_Jump), 0xFFF4B66E(Code_Near_Call), 0xFFF4B677(Code_Near_Call), 0xFFF4B680(Code_Near_Call), 0xFFF4B689(Code_Near_Call)
  FFF4B9CE  5B12              movu.b  r1, r2
  FFF4B9D0  FB121AD60000      mov.l   #byte_D61A, r1  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B9D6  B093              movu.b  2[r1], r3
  FFF4B9D8  6614              mov.l   #1, r4
  FFF4B9DA  6103              cmp     #0, r3
  FFF4B9DC  1A                bne.s   loc_FFF4B9E6  ; XREF OUT: 0xFFF4B9E6:loc_FFF4B9E6
  FFF4B9DD  6102              cmp     #0, r2
  FFF4B9DF  200D              beq.b   loc_FFF4B9EC  ; XREF OUT: 0xFFF4B9EC:loc_FFF4B9EC
  FFF4B9E1  6112              cmp     #1, r2
  FFF4B9E3  11                beq.s   loc_FFF4B9EC  ; XREF OUT: 0xFFF4B9EC:loc_FFF4B9EC
  FFF4B9E4  2E0F              bra.b   loc_FFF4B9F3  ; XREF OUT: 0xFFF4B9F3:loc_FFF4B9F3
loc_FFF4B9E6:
  ; XREF IN: 0xFFF4B9DC(Code_Near_Jump)
  FFF4B9E6  6122              cmp     #2, r2
  FFF4B9E8  14                beq.s   loc_FFF4B9EC  ; XREF OUT: 0xFFF4B9EC:loc_FFF4B9EC
  FFF4B9E9  6132              cmp     #3, r2
  FFF4B9EB  18                bne.s   loc_FFF4B9F3  ; XREF OUT: 0xFFF4B9F3:loc_FFF4B9F3
loc_FFF4B9EC:
  ; XREF IN: 0xFFF4B9DF(Code_Near_Jump), 0xFFF4B9E3(Code_Near_Jump), 0xFFF4B9E8(Code_Near_Jump)
  FFF4B9EC  6601              mov.l   #0, r1
  FFF4B9EE  39D2FE            bsr.w   sub_FFF4B8C0  ; XREF OUT: 0xFFF4B8C0:sub_FFF4B8C0
  FFF4B9F1  EF14              mov.l   r1, r4
loc_FFF4B9F3:
  ; XREF IN: 0xFFF4B9E4(Code_Near_Jump), 0xFFF4B9EB(Code_Near_Jump)
  FFF4B9F3  EF41              mov.l   r4, r1
  FFF4B9F5  02                rts
