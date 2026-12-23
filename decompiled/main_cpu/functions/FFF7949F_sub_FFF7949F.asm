; ============================================================================
; Function: sub_FFF7949F
; Address:  0xFFF7949F - 0xFFF794EF (size=80 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF77630 (sub_FFF77630) [Code_Near_Call]
;   -> 0xFFF77CAA (sub_FFF77CAA) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF7949F:
  FFF7949F  6E68              pushm   r6-r8
  FFF794A1  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF794A7  EC48              mov.l   [r4], r8
  FFF794A9  EF17              mov.l   r1, r7
  FFF794AB  EC81              mov.l   [r8], r1
  FFF794AD  05881000          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF794B1  397FE1            bsr.w   sub_FFF77630  ; XREF OUT: 0xFFF77630:sub_FFF77630
  FFF794B4  EF16              mov.l   r1, r6
  FFF794B6  718124            add     #24h, r8, r1 ; '$'
  FFF794B9  FB26FF            mov.l   #-1, r2
  FFF794BC  EF73              mov.l   r7, r3
  FFF794BE  39ECE7            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF794C1  6106              cmp     #0, r6
  FFF794C3  200F              beq.b   loc_FFF794D2  ; XREF OUT: 0xFFF794D2:loc_FFF794D2
  FFF794C5  71811C            add     #1Ch, r8, r1
  FFF794C8  FB26FF            mov.l   #-1, r2
  FFF794CB  EF73              mov.l   r7, r3
  FFF794CD  39DDE7            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF794D0  2E14              bra.b   loc_FFF794E4  ; XREF OUT: 0xFFF794E4:loc_FFF794E4
loc_FFF794D2:
  ; XREF IN: 0xFFF794C3(Code_Near_Jump)
  FFF794D2  EF16              mov.l   r1, r6
  FFF794D4  71811C            add     #1Ch, r8, r1
  FFF794D7  FB26FF            mov.l   #-1, r2
  FFF794DA  EF73              mov.l   r7, r3
  FFF794DC  39CEE7            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF794DF  6106              cmp     #0, r6
  FFF794E1  1B                bne.s   loc_FFF794E4  ; XREF OUT: 0xFFF794E4:loc_FFF794E4
  FFF794E2  EF16              mov.l   r1, r6
loc_FFF794E4:
  ; XREF IN: 0xFFF794D0(Code_Near_Jump), 0xFFF794E1(Code_Near_Jump)
  FFF794E4  EC81              mov.l   [r8], r1
  FFF794E6  05651000          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF794EA  EF61              mov.l   r6, r1
  FFF794EC  3F6803            rtsd    #0Ch, r6-r8
