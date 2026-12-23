; ============================================================================
; Function: sub_FFF2C904
; Address:  0xFFF2C904 - 0xFFF2C93B (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C846 (sub_FFF2C813) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2C93B (sub_FFF2C93B) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
; ============================================================================

sub_FFF2C904:
  ; XREF IN: 0xFFF2C846(Code_Near_Call)
  FFF2C904  6E67              pushm   r6-r7
  FFF2C906  5B16              movu.b  r1, r6
  FFF2C908  EF61              mov.l   r6, r1
  FFF2C90A  393100            bsr.w   sub_FFF2C93B  ; XREF OUT: 0xFFF2C93B:sub_FFF2C93B
  FFF2C90D  EF17              mov.l   r1, r7
  FFF2C90F  7551F0            cmp     #-10h, r1
  FFF2C912  1A                bne.s   loc_FFF2C91C  ; XREF OUT: 0xFFF2C91C:loc_FFF2C91C
  FFF2C913  6603              mov.l   #0, r3
  FFF2C915  6612              mov.l   #1, r2
  FFF2C917  754154            mov.l   #54h, r1 ; 'T'
  FFF2C91A  2E0E              bra.b   loc_FFF2C928  ; XREF OUT: 0xFFF2C928:loc_FFF2C928
loc_FFF2C91C:
  ; XREF IN: 0xFFF2C912(Code_Near_Jump)
  FFF2C91C  7551F1            cmp     #-0Fh, r1
  FFF2C91F  210E              bne.b   loc_FFF2C92D  ; XREF OUT: 0xFFF2C92D:loc_FFF2C92D
  FFF2C921  6603              mov.l   #0, r3
  FFF2C923  6612              mov.l   #1, r2
  FFF2C925  754155            mov.l   #55h, r1 ; 'U'
loc_FFF2C928:
  ; XREF IN: 0xFFF2C91A(Code_Near_Jump)
  FFF2C928  058646FE          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF2C92C  0A                bra.s   loc_FFF2C936  ; XREF OUT: 0xFFF2C936:loc_FFF2C936
loc_FFF2C92D:
  ; XREF IN: 0xFFF2C91F(Code_Near_Jump)
  FFF2C92D  72619E00          add     #9Eh, r6, r1
  FFF2C931  5F11              movu.w  r1, r1
  FFF2C933  39D5F4            bsr.w   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
loc_FFF2C936:
  ; XREF IN: 0xFFF2C92C(Code_Near_Jump)
  FFF2C936  EF71              mov.l   r7, r1
  FFF2C938  3F6702            rtsd    #8, r6-r7
