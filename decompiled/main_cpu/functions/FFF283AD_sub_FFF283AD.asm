; ============================================================================
; Function: sub_FFF283AD
; Address:  0xFFF283AD - 0xFFF283D4 (size=92 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF2854B (sub_FFF284F7) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF2822F (sub_FFF2822F) [Code_Near_Call]
;   -> 0xFFF2822F (sub_FFF2822F) [Code_Near_Jump]
;   -> 0xFFF28281 (sub_FFF28281) [Code_Near_Call]
;   -> 0xFFF2829F (sub_FFF2829F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E921: 'C: .  -'
; ============================================================================

; --- Chunk 0xFFF283AD..0xFFF283D4 ---
sub_FFF283AD:
  ; XREF IN: 0xFFF2854B(Code_Near_Call)
  FFF283AD  6E67              pushm   r6-r7
  FFF283AF  EF27              mov.l   r2, r7
  FFF283B1  754342            mov.l   #42h, r3 ; 'B'
  FFF283B4  754220            mov.l   #20h, r2 ; ' '
  FFF283B7  EF16              mov.l   r1, r6
  FFF283B9  7F88              sstr.b
  FFF283BB  716104            add     #4, r6, r1
  FFF283BE  5B77              movu.b  r7, r7
  FFF283C0  39C1FE            bsr.w   sub_FFF28281  ; XREF OUT: 0xFFF28281:sub_FFF28281
  FFF283C3  6107              cmp     #0, r7
  FFF283C5  17                beq.s   loc_FFF283CC  ; XREF OUT: 0xFFF283CC:loc_FFF283CC
  FFF283C6  71610F            add     #0Fh, r6, r1
  FFF283C9  39D6FE            bsr.w   sub_FFF2829F  ; XREF OUT: 0xFFF2829F:sub_FFF2829F
loc_FFF283CC:
  ; XREF IN: 0xFFF283C5(Code_Near_Jump)
  FFF283CC  716125            add     #25h, r6, r1 ; '%'
  FFF283CF  6F67              popm    r6-r7
  FFF283D1  387BFE            bra.w   loc_FFF2824C  ; XREF OUT: 0xFFF2824C:loc_FFF2824C
; --- Chunk 0xFFF2824C..0xFFF28281 ---
loc_FFF2824C:
  ; XREF IN: 0xFFF283D1(Code_Near_Jump)
  FFF2824C  6E67              pushm   r6-r7
  FFF2824E  EF16              mov.l   r1, r6
  FFF28250  FB2221E9F9FF      mov.l   #aC_2, r2; "C: .  -"  ; XREF OUT: 0xFFF9E921:aC_2
  FFF28256  FB72D8B10000      mov.l   #byte_B1D8, r7  ; XREF OUT: 0x0000B1D8:byte_B1D8
  FFF2825C  05AB28FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF28260  EF72              mov.l   r7, r2
  FFF28262  716102            add     #2, r6, r1
  FFF28265  6613              mov.l   #1, r3
  FFF28267  39C8FF            bsr.w   sub_FFF2822F  ; XREF OUT: 0xFFF2822F:sub_FFF2822F
  FFF2826A  717201            add     #1, r7, r2
  FFF2826D  716104            add     #4, r6, r1
  FFF28270  6623              mov.l   #2, r3
  FFF28272  39BDFF            bsr.w   sub_FFF2822F  ; XREF OUT: 0xFFF2822F:sub_FFF2822F
  FFF28275  717203            add     #3, r7, r2
  FFF28278  716107            add     #7, r6, r1
  FFF2827B  6633              mov.l   #3, r3
  FFF2827D  6F67              popm    r6-r7
  FFF2827F  2EB0              bra.b   sub_FFF2822F  ; XREF OUT: 0xFFF2822F:sub_FFF2822F
