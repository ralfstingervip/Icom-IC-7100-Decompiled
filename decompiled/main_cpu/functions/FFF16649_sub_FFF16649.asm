; ============================================================================
; Function: sub_FFF16649
; Address:  0xFFF16649 - 0xFFF166C2 (size=121 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF14A98 (sub_FFF14A1F) [Code_Near_Call]
;   <- 0xFFF166FC (sub_FFF166C2) [Code_Near_Call]
;   <- 0xFFF16786 (sub_FFF16738) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF173E9 (sub_FFF173E9) [Code_Near_Call]
; ============================================================================

sub_FFF16649:
  ; XREF IN: 0xFFF14A98(Code_Near_Call), 0xFFF166FC(Code_Near_Call), 0xFFF16786(Code_Near_Call)
  FFF16649  7EA6              push.l  r6
  FFF1664B  5814              movu.b  [r1], r4
  FFF1664D  6616              mov.l   #1, r6
  FFF1664F  6114              cmp     #1, r4
  FFF16651  296C              blt.b   loc_FFF166BD  ; XREF OUT: 0xFFF166BD:loc_FFF166BD
  FFF16653  75545E            cmp     #5Eh, r4 ; '^'
  FFF16656  2A67              bgt.b   loc_FFF166BD  ; XREF OUT: 0xFFF166BD:loc_FFF166BD
  FFF16658  B01D              movu.b  1[r1], r5
  FFF1665A  6115              cmp     #1, r5
  FFF1665C  2961              blt.b   loc_FFF166BD  ; XREF OUT: 0xFFF166BD:loc_FFF166BD
  FFF1665E  75555E            cmp     #5Eh, r5 ; '^'
  FFF16661  2A5C              bgt.b   loc_FFF166BD  ; XREF OUT: 0xFFF166BD:loc_FFF166BD
  FFF16663  714520            add     #20h, r4, r5 ; ' '
  FFF16666  C315              mov.b   r5, [r1]
  FFF16668  B01D              movu.b  1[r1], r5
  FFF1666A  715320            add     #20h, r5, r3 ; ' '
  FFF1666D  801B              mov.b   r3, 1[r1]
  FFF1666F  5814              movu.b  [r1], r4
  FFF16671  EF45              mov.l   r4, r5
  FFF16673  FD748502          div     #2, r5
  FFF16677  6325              mul     #2, r5
  FFF16679  4354              sub     r5, r4
  FFF1667B  2011              beq.b   loc_FFF1668C  ; XREF OUT: 0xFFF1668C:loc_FFF1668C
  FFF1667D  713520            add     #20h, r3, r5 ; ' '
  FFF16680  801D              mov.b   r5, 1[r1]
  FFF16682  5B55              movu.b  r5, r5
  FFF16684  75557F            cmp     #7Fh, r5
  FFF16687  2A0A              bgt.b   loc_FFF16691  ; XREF OUT: 0xFFF16691:loc_FFF16691
  FFF16689  6015              sub     #1, r5
  FFF1668B  0C                bra.s   loc_FFF1668F  ; XREF OUT: 0xFFF1668F:loc_FFF1668F
loc_FFF1668C:
  ; XREF IN: 0xFFF1667B(Code_Near_Jump)
  FFF1668C  71357E            add     #7Eh, r3, r5 ; '~'
loc_FFF1668F:
  ; XREF IN: 0xFFF1668B(Code_Near_Jump)
  FFF1668F  801D              mov.b   r5, 1[r1]
loc_FFF16691:
  ; XREF IN: 0xFFF16687(Code_Near_Jump)
  FFF16691  5814              movu.b  [r1], r4
  FFF16693  EF45              mov.l   r4, r5
  FFF16695  7C04              btst    #0, r4
  FFF16697  10                beq.s   loc_FFF1669F  ; XREF OUT: 0xFFF1669F:loc_FFF1669F
  FFF16698  714501            add     #1, r4, r5
  FFF1669B  C315              mov.b   r5, [r1]
  FFF1669D  5B55              movu.b  r5, r5
loc_FFF1669F:
  ; XREF IN: 0xFFF16697(Code_Near_Jump)
  FFF1669F  6A15              shar    #1, r5
  FFF166A1  715470            add     #70h, r5, r4 ; 'p'
  FFF166A4  C314              mov.b   r4, [r1]
  FFF166A6  5B44              movu.b  r4, r4
  FFF166A8  7554A0            cmp     #-60h, r4
  FFF166AB  2907              blt.b   loc_FFF166B2  ; XREF OUT: 0xFFF166B2:loc_FFF166B2
  FFF166AD  714540            add     #40h, r4, r5 ; '@'
  FFF166B0  C315              mov.b   r5, [r1]
loc_FFF166B2:
  ; XREF IN: 0xFFF166AB(Code_Near_Jump)
  FFF166B2  39370D            bsr.w   sub_FFF173E9  ; XREF OUT: 0xFFF173E9:sub_FFF173E9
  FFF166B5  7701FFFF00        cmp     #0FFFFh, r1
  FFF166BA  13                beq.s   loc_FFF166BD  ; XREF OUT: 0xFFF166BD:loc_FFF166BD
  FFF166BB  6606              mov.l   #0, r6
loc_FFF166BD:
  ; XREF IN: 0xFFF16651(Code_Near_Jump), 0xFFF16656(Code_Near_Jump), 0xFFF1665C(Code_Near_Jump), 0xFFF16661(Code_Near_Jump), 0xFFF166BA(Code_Near_Jump)
  FFF166BD  EF61              mov.l   r6, r1
  FFF166BF  3F6601            rtsd    #4, r6-r6
