; ============================================================================
; Function: sub_FFF59C15
; Address:  0xFFF59C15 - 0xFFF59C5E (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59A8D (sub_FFF59A76) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF59D35 (sub_FFF59D35) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
; ============================================================================

sub_FFF59C15:
  ; XREF IN: 0xFFF59A8D(Code_Near_Call)
  FFF59C15  6E69              pushm   r6-r9
  FFF59C17  6080              sub     #8, sp
  FFF59C19  EF19              mov.l   r1, r9
  FFF59C1B  6608              mov.l   #0, r8
  FFF59C1D  FB720CD00000      mov.l   #byte_D00C, r7  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59C23  FB6299F80000      mov.l   #byte_F899, r6  ; XREF OUT: 0x0000F899:byte_F899
loc_FFF59C29:
  ; XREF IN: 0xFFF59C59(Code_Near_Jump)
  FFF59C29  754232            mov.l   #32h, r2 ; '2'
  FFF59C2C  EF83              mov.l   r8, r3
  FFF59C2E  EF71              mov.l   r7, r1
  FFF59C30  390501            bsr.w   sub_FFF59D35  ; XREF OUT: 0xFFF59D35:sub_FFF59D35
  FFF59C33  711200            add     #0, r1, r2
  FFF59C36  210C              bne.b   loc_FFF59C42  ; XREF OUT: 0xFFF59C42:loc_FFF59C42
  FFF59C38  EF01              mov.l   sp, r1
  FFF59C3A  6683              mov.l   #8, r3
  FFF59C3C  754220            mov.l   #20h, r2 ; ' '
  FFF59C3F  7F88              sstr.b
  FFF59C41  0A                bra.s   loc_FFF59C4B  ; XREF OUT: 0xFFF59C4B:loc_FFF59C4B
loc_FFF59C42:
  ; XREF IN: 0xFFF59C36(Code_Near_Jump)
  FFF59C42  6643              mov.l   #4, r3
  FFF59C44  5B94              movu.b  r9, r4
  FFF59C46  EF01              mov.l   sp, r1
  FFF59C48  390105            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
loc_FFF59C4B:
  ; XREF IN: 0xFFF59C41(Code_Near_Jump)
  FFF59C4B  EF61              mov.l   r6, r1
  FFF59C4D  EF02              mov.l   sp, r2
  FFF59C4F  6218              add     #1, r8
  FFF59C51  05B9DEFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59C55  6276              add     #7, r6
  FFF59C57  6128              cmp     #2, r8
  FFF59C59  29D0              blt.b   loc_FFF59C29  ; XREF OUT: 0xFFF59C29:loc_FFF59C29
  FFF59C5B  3F6906            rtsd    #18h, r6-r9
