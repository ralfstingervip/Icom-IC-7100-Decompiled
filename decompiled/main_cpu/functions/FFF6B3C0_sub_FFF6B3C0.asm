; ============================================================================
; Function: sub_FFF6B3C0
; Address:  0xFFF6B3C0 - 0xFFF6B3F3 (size=51 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF22CBC (sub_FFF22CAB) [Code_Near_Call]
;   <- 0xFFF22D07 (sub_FFF22D03) [Code_Near_Call]
;   <- 0xFFF22D42 (sub_FFF22D3E) [Code_Near_Call]
;   <- 0xFFF22D9D (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF3C609 (sub_FFF3C603) [Code_Near_Call]
;   <- 0xFFF6643E (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF6AA22 (sub_FFF6AA19) [Code_Near_Call]
;   <- 0xFFF6AA53 (sub_FFF6AA4A) [Code_Near_Call]
;   <- 0xFFF6AAB0 (sub_FFF6AA7B) [Code_Near_Call]
;   <- 0xFFF6AAF3 (sub_FFF6AABE) [Code_Near_Call]
;   <- 0xFFF6AB94 (sub_FFF6AB71) [Code_Near_Call]
;   <- 0xFFF6ABD9 (sub_FFF6ABA6) [Code_Near_Call]
;   <- 0xFFF6AC04 (sub_FFF6ABEB) [Code_Near_Call]
;   <- 0xFFF6ACBB (sub_FFF6AC8C) [Code_Near_Call]
;   <- 0xFFF6ACE3 (sub_FFF6ACDE) [Code_Near_Call]
;   <- 0xFFF6AD24 (sub_FFF6AD1F) [Code_Near_Call]
;   <- 0xFFF6AD7F (sub_FFF6AD60) [Code_Near_Call]
;   <- 0xFFF6ADCF (sub_FFF6ADB0) [Code_Near_Call]
;   <- 0xFFF6AFD2 (sub_FFF6AFB8) [Code_Near_Call]
;   <- 0xFFF6B046 (sub_FFF6B01A) [Code_Near_Call]
;   <- 0xFFF6B074 (sub_FFF6B062) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
; ============================================================================

sub_FFF6B3C0:
  ; XREF IN: 0xFFF22CBC(Code_Near_Call), 0xFFF22D07(Code_Near_Call), 0xFFF22D42(Code_Near_Call), 0xFFF22D9D(Code_Near_Call), 0xFFF3C609(Code_Near_Call), 0xFFF6643E(Code_Near_Call), 0xFFF6AA22(Code_Near_Call), 0xFFF6AA53(Code_Near_Call), ... (+13)
  FFF6B3C0  6E67              pushm   r6-r7
  FFF6B3C2  EF16              mov.l   r1, r6
  FFF6B3C4  39C3FF            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6B3C7  6607              mov.l   #0, r7
  FFF6B3C9  6101              cmp     #0, r1
  FFF6B3CB  2010              beq.b   loc_FFF6B3DB  ; XREF OUT: 0xFFF6B3DB:loc_FFF6B3DB
  FFF6B3CD  6111              cmp     #1, r1
  FFF6B3CF  2012              beq.b   loc_FFF6B3E1  ; XREF OUT: 0xFFF6B3E1:loc_FFF6B3E1
  FFF6B3D1  6131              cmp     #3, r1
  FFF6B3D3  2012              beq.b   loc_FFF6B3E5  ; XREF OUT: 0xFFF6B3E5:loc_FFF6B3E5
  FFF6B3D5  6141              cmp     #4, r1
  FFF6B3D7  2012              beq.b   loc_FFF6B3E9  ; XREF OUT: 0xFFF6B3E9:loc_FFF6B3E9
  FFF6B3D9  2E15              bra.b   loc_FFF6B3EE  ; XREF OUT: 0xFFF6B3EE:loc_FFF6B3EE
loc_FFF6B3DB:
  ; XREF IN: 0xFFF6B3CB(Code_Near_Jump)
  FFF6B3DB  7C36              btst    #3, r6
  FFF6B3DD  210F              bne.b   loc_FFF6B3EC  ; XREF OUT: 0xFFF6B3EC:loc_FFF6B3EC
  FFF6B3DF  2E0F              bra.b   loc_FFF6B3EE  ; XREF OUT: 0xFFF6B3EE:loc_FFF6B3EE
loc_FFF6B3E1:
  ; XREF IN: 0xFFF6B3CF(Code_Near_Jump)
  FFF6B3E1  7C26              btst    #2, r6
  FFF6B3E3  19                bne.s   loc_FFF6B3EC  ; XREF OUT: 0xFFF6B3EC:loc_FFF6B3EC
  FFF6B3E4  0A                bra.s   loc_FFF6B3EE  ; XREF OUT: 0xFFF6B3EE:loc_FFF6B3EE
loc_FFF6B3E5:
  ; XREF IN: 0xFFF6B3D3(Code_Near_Jump)
  FFF6B3E5  7C16              btst    #1, r6
  FFF6B3E7  1D                bne.s   loc_FFF6B3EC  ; XREF OUT: 0xFFF6B3EC:loc_FFF6B3EC
  FFF6B3E8  0E                bra.s   loc_FFF6B3EE  ; XREF OUT: 0xFFF6B3EE:loc_FFF6B3EE
loc_FFF6B3E9:
  ; XREF IN: 0xFFF6B3D7(Code_Near_Jump)
  FFF6B3E9  7C06              btst    #0, r6
  FFF6B3EB  13                beq.s   loc_FFF6B3EE  ; XREF OUT: 0xFFF6B3EE:loc_FFF6B3EE
loc_FFF6B3EC:
  ; XREF IN: 0xFFF6B3DD(Code_Near_Jump), 0xFFF6B3E3(Code_Near_Jump), 0xFFF6B3E7(Code_Near_Jump)
  FFF6B3EC  6617              mov.l   #1, r7
loc_FFF6B3EE:
  ; XREF IN: 0xFFF6B3D9(Code_Near_Jump), 0xFFF6B3DF(Code_Near_Jump), 0xFFF6B3E4(Code_Near_Jump), 0xFFF6B3E8(Code_Near_Jump), 0xFFF6B3EB(Code_Near_Jump)
  FFF6B3EE  EF71              mov.l   r7, r1
  FFF6B3F0  3F6702            rtsd    #8, r6-r7
