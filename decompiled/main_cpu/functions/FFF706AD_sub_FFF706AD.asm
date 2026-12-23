; ============================================================================
; Function: sub_FFF706AD
; Address:  0xFFF706AD - 0xFFF706E6 (size=57 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF70FE0 (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF7108B (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF71268 (sub_FFF71245) [Code_Near_Call]
;   <- 0xFFF715E1 (sub_FFF715D5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70636 (sub_FFF70636) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF706AD:
  ; XREF IN: 0xFFF70FE0(Code_Near_Call), 0xFFF7108B(Code_Near_Call), 0xFFF71268(Code_Near_Call), 0xFFF715E1(Code_Near_Call)
  FFF706AD  6E68              pushm   r6-r8
  FFF706AF  6040              sub     #4, sp
  FFF706B1  EF17              mov.l   r1, r7
  FFF706B3  5B28              movu.b  r2, r8
  FFF706B5  2E27              bra.b   loc_FFF706DC  ; XREF OUT: 0xFFF706DC:loc_FFF706DC
loc_FFF706B7:
  ; XREF IN: 0xFFF706E1(Code_Near_Jump)
  FFF706B7  EF02              mov.l   sp, r2
  FFF706B9  6611              mov.l   #1, r1
  FFF706BB  397BFF            bsr.w   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF706BE  711600            add     #0, r1, r6
  FFF706C1  2811              bge.b   loc_FFF706D2  ; XREF OUT: 0xFFF706D2:loc_FFF706D2
  FFF706C3  FB1200BE62C0      mov.l   #-3F9D4200h, r1
  FFF706C9  057CFBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF706CD  EF61              mov.l   r6, r1
  FFF706CF  3F6804            rtsd    #10h, r6-r8
loc_FFF706D2:
  ; XREF IN: 0xFFF706C1(Code_Near_Jump)
  FFF706D2  4408              cmp     4+var_4[sp], r8
  FFF706D4  1E                bne.s   loc_FFF706DA  ; XREF OUT: 0xFFF706DA:loc_FFF706DA
  FFF706D5  6601              mov.l   #0, r1
  FFF706D7  3F6804            rtsd    #10h, r6-r8
loc_FFF706DA:
  ; XREF IN: 0xFFF706D4(Code_Near_Jump)
  FFF706DA  6017              sub     #1, r7
loc_FFF706DC:
  ; XREF IN: 0xFFF706B5(Code_Near_Jump)
  FFF706DC  FB16F9            mov.l   #-7, r1
  FFF706DF  6107              cmp     #0, r7
  FFF706E1  21D6              bne.b   loc_FFF706B7  ; XREF OUT: 0xFFF706B7:loc_FFF706B7
  FFF706E3  3F6804            rtsd    #10h, r6-r8
