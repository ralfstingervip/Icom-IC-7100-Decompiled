; ============================================================================
; Function: sub_FFF7A588
; Address:  0xFFF7A588 - 0xFFF7A5B1 (size=41 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF77E0F (sub_FFF77E01) [Code_Near_Call]
;   <- 0xFFF77EB9 (sub_FFF77EA6) [Code_Near_Call]
;   <- 0xFFF783B4 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78AC0 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78C9B (sub_FFF78C7E) [Code_Near_Call]
;   <- 0xFFF78D22 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E64 (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF78F45 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF78F5C (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF790BD (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF7919F (sub_FFF79182) [Code_Near_Call]
; ============================================================================

sub_FFF7A588:
  ; XREF IN: 0xFFF77E0F(Code_Near_Call), 0xFFF77EB9(Code_Near_Call), 0xFFF783B4(Code_Near_Call), 0xFFF78AC0(Code_Near_Call), 0xFFF78C9B(Code_Near_Call), 0xFFF78D22(Code_Near_Call), 0xFFF78E64(Code_Near_Call), 0xFFF78F45(Code_Near_Call), ... (+3)
  FFF7A588  6E68              pushm   r6-r8
  FFF7A58A  EF38              mov.l   r3, r8
  FFF7A58C  EF17              mov.l   r1, r7
  FFF7A58E  FB1AEAB9          mov.l   #-4616h, r1
  FFF7A592  6102              cmp     #0, r2
  FFF7A594  201A              beq.b   loc_FFF7A5AE  ; XREF OUT: 0xFFF7A5AE:loc_FFF7A5AE
  FFF7A596  EF71              mov.l   r7, r1
  FFF7A598  7183FF            add     #-1, r8, r3
  FFF7A59B  FF2673            add     r7, r3, r6
  FFF7A59E  7F87              smovu
  FFF7A5A0  6602              mov.l   #0, r2
  FFF7A5A2  FF0136            sub     r3, r6, r1
  FFF7A5A5  7F88              sstr.b
  FFF7A5A7  6017              sub     #1, r7
  FFF7A5A9  6601              mov.l   #0, r1
  FFF7A5AB  FE0871            mov.b   r1, [r8, r7]
loc_FFF7A5AE:
  ; XREF IN: 0xFFF7A594(Code_Near_Jump)
  FFF7A5AE  3F6803            rtsd    #0Ch, r6-r8
