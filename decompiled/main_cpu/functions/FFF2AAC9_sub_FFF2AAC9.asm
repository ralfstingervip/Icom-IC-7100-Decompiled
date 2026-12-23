; ============================================================================
; Function: sub_FFF2AAC9
; Address:  0xFFF2AAC9 - 0xFFF2AB29 (size=96 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF081C2 (sub_FFF0818E) [Code_Near_Call]
;   <- 0xFFF23418 (sub_FFF23411) [Code_Near_Call]
;   <- 0xFFF23450 (sub_FFF23449) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2AB6F (sub_FFF2AB6F) [Code_Near_Call]
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2AF85 (sub_FFF2AF85) [Code_Near_Call]
;   -> 0xFFF2B010 (sub_FFF2B010) [Code_Near_Call]
; ============================================================================

sub_FFF2AAC9:
  ; XREF IN: 0xFFF081C2(Code_Near_Call), 0xFFF23418(Code_Near_Call), 0xFFF23450(Code_Near_Call)
  FFF2AAC9  6E69              pushm   r6-r9
  FFF2AACB  5B16              movu.b  r1, r6
  FFF2AACD  EF61              mov.l   r6, r1
  FFF2AACF  EF27              mov.l   r2, r7
  FFF2AAD1  EF39              mov.l   r3, r9
  FFF2AAD3  399C00            bsr.w   sub_FFF2AB6F  ; XREF OUT: 0xFFF2AB6F:sub_FFF2AB6F
  FFF2AAD6  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AADC  EF18              mov.l   r1, r8
  FFF2AADE  F5574A            btst    #7, 4Ah[r5].b
  FFF2AAE1  2143              bne.b   loc_FFF2AB24  ; XREF OUT: 0xFFF2AB24:loc_FFF2AB24
  FFF2AAE3  6106              cmp     #0, r6
  FFF2AAE5  1E                bne.s   loc_FFF2AAEB  ; XREF OUT: 0xFFF2AAEB:loc_FFF2AAEB
  FFF2AAE6  F5564A            btst    #6, 4Ah[r5].b
  FFF2AAE9  203B              beq.b   loc_FFF2AB24  ; XREF OUT: 0xFFF2AB24:loc_FFF2AB24
loc_FFF2AAEB:
  ; XREF IN: 0xFFF2AAE5(Code_Near_Jump)
  FFF2AAEB  755864            cmp     #64h, r8 ; 'd'
  FFF2AAEE  2836              bge.b   loc_FFF2AB24  ; XREF OUT: 0xFFF2AB24:loc_FFF2AB24
  FFF2AAF0  EF81              mov.l   r8, r1
  FFF2AAF2  396504            bsr.w   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF2AAF5  6101              cmp     #0, r1
  FFF2AAF7  212D              bne.b   loc_FFF2AB24  ; XREF OUT: 0xFFF2AB24:loc_FFF2AB24
  FFF2AAF9  5B99              movu.b  r9, r9
  FFF2AAFB  6109              cmp     #0, r9
  FFF2AAFD  2122              bne.b   loc_FFF2AB1F  ; XREF OUT: 0xFFF2AB1F:loc_FFF2AB1F
  FFF2AAFF  5B77              movu.b  r7, r7
  FFF2AB01  6127              cmp     #2, r7
  FFF2AB03  210D              bne.b   loc_FFF2AB10  ; XREF OUT: 0xFFF2AB10:loc_FFF2AB10
  FFF2AB05  EF81              mov.l   r8, r1
  FFF2AB07  397E04            bsr.w   sub_FFF2AF85  ; XREF OUT: 0xFFF2AF85:sub_FFF2AF85
  FFF2AB0A  FD74D101          xor     #1, r1
  FFF2AB0E  EF17              mov.l   r1, r7
loc_FFF2AB10:
  ; XREF IN: 0xFFF2AB03(Code_Near_Jump)
  FFF2AB10  5B72              movu.b  r7, r2
  FFF2AB12  EF81              mov.l   r8, r1
  FFF2AB14  39FC04            bsr.w   sub_FFF2B010  ; XREF OUT: 0xFFF2B010:sub_FFF2B010
  FFF2AB17  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2AB1D  F054              bset    #4, [r5].b
loc_FFF2AB1F:
  ; XREF IN: 0xFFF2AAFD(Code_Near_Jump)
  FFF2AB1F  6601              mov.l   #0, r1
  FFF2AB21  3F6904            rtsd    #10h, r6-r9
loc_FFF2AB24:
  ; XREF IN: 0xFFF2AAE1(Code_Near_Jump), 0xFFF2AAE9(Code_Near_Jump), 0xFFF2AAEE(Code_Near_Jump), 0xFFF2AAF7(Code_Near_Jump)
  FFF2AB24  6611              mov.l   #1, r1
  FFF2AB26  3F6904            rtsd    #10h, r6-r9
