; ============================================================================
; Function: sub_FFF4846B
; Address:  0xFFF4846B - 0xFFF484EA (size=127 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF48F62 (sub_FFF48F53) [Code_Near_Call]
;   <- 0xFFF49053 (sub_FFF49014) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF4864B (sub_FFF4864B) [Code_Near_Call]
;   -> 0xFFF4840B (sub_FFF4840B) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF4846B:
  ; XREF IN: 0xFFF48F62(Code_Near_Call), 0xFFF49053(Code_Near_Call)
  FFF4846B  6E6A              pushm   r6-r10
  FFF4846D  5B22              movu.b  r2, r2
  FFF4846F  EF39              mov.l   r3, r9
  FFF48471  EF18              mov.l   r1, r8
  FFF48473  39B401            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48476  6617              mov.l   #1, r7
  FFF48478  EF16              mov.l   r1, r6
  FFF4847A  7551FF            cmp     #-1, r1
  FFF4847D  2068              beq.b   loc_FFF484E5  ; XREF OUT: 0xFFF484E5:loc_FFF484E5
  FFF4847F  EF91              mov.l   r9, r1
  FFF48481  6693              mov.l   #9, r3
  FFF48483  754230            mov.l   #30h, r2 ; '0'
  FFF48486  7F88              sstr.b
  FFF48488  6216              add     #1, r6
  FFF4848A  4B68              add     r6, r8
  FFF4848C  75432C            mov.l   #2Ch, r3 ; ','
  FFF4848F  75422E            mov.l   #2Eh, r2 ; '.'
  FFF48492  EF81              mov.l   r8, r1
  FFF48494  39B701            bsr.w   sub_FFF4864B  ; XREF OUT: 0xFFF4864B:sub_FFF4864B
  FFF48497  6161              cmp     #6, r1
  FFF48499  2A4C              bgt.b   loc_FFF484E5  ; XREF OUT: 0xFFF484E5:loc_FFF484E5
  FFF4849B  EF16              mov.l   r1, r6
  FFF4849D  7E11              neg     r1
  FFF4849F  719A06            add     #6, r9, r10
  FFF484A2  4BA1              add     r10, r1
  FFF484A4  EF82              mov.l   r8, r2
  FFF484A6  EF63              mov.l   r6, r3
  FFF484A8  7F8F              smovf
  FFF484AA  EF91              mov.l   r9, r1
  FFF484AC  395FFF            bsr.w   sub_FFF4840B  ; XREF OUT: 0xFFF4840B:sub_FFF4840B
  FFF484AF  EF17              mov.l   r1, r7
  FFF484B1  6107              cmp     #0, r7
  FFF484B3  2132              bne.b   loc_FFF484E5  ; XREF OUT: 0xFFF484E5:loc_FFF484E5
  FFF484B5  4B68              add     r6, r8
  FFF484B7  66D3              mov.l   #0Dh, r3
  FFF484B9  75422C            mov.l   #2Ch, r2 ; ','
  FFF484BC  EF81              mov.l   r8, r1
  FFF484BE  398D01            bsr.w   sub_FFF4864B  ; XREF OUT: 0xFFF4864B:sub_FFF4864B
  FFF484C1  6121              cmp     #2, r1
  FFF484C3  2922              blt.b   loc_FFF484E5  ; XREF OUT: 0xFFF484E5:loc_FFF484E5
  FFF484C5  6011              sub     #1, r1
  FFF484C7  6218              add     #1, r8
  FFF484C9  5B16              movu.b  r1, r6
  FFF484CB  6603              mov.l   #0, r3
  FFF484CD  EF81              mov.l   r8, r1
  FFF484CF  EF62              mov.l   r6, r2
  FFF484D1  3908FF            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF484D4  711700            add     #0, r1, r7
  FFF484D7  210E              bne.b   loc_FFF484E5  ; XREF OUT: 0xFFF484E5:loc_FFF484E5
  FFF484D9  FD745603          min     #3, r6
  FFF484DD  EFA1              mov.l   r10, r1
  FFF484DF  5B63              movu.b  r6, r3
  FFF484E1  EF82              mov.l   r8, r2
  FFF484E3  7F8F              smovf
loc_FFF484E5:
  ; XREF IN: 0xFFF4847D(Code_Near_Jump), 0xFFF48499(Code_Near_Jump), 0xFFF484B3(Code_Near_Jump), 0xFFF484C3(Code_Near_Jump), 0xFFF484D7(Code_Near_Jump)
  FFF484E5  EF71              mov.l   r7, r1
  FFF484E7  3F6A05            rtsd    #14h, r6-r10
