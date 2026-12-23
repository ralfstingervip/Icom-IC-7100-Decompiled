; ============================================================================
; Function: sub_FFF141CC
; Address:  0xFFF141CC - 0xFFF14213 (size=71 bytes, chunks=1)
; ============================================================================

sub_FFF141CC:
  FFF141CC  660F              mov.l   #0, r15
  FFF141CE  5B33              movu.b  r3, r3
  FFF141D0  2E3E              bra.b   loc_FFF1420E  ; XREF OUT: 0xFFF1420E:loc_FFF1420E
loc_FFF141D2:
  ; XREF IN: 0xFFF14210(Code_Near_Jump)
  FFF141D2  5824              movu.b  [r2], r4
  FFF141D4  755430            cmp     #30h, r4 ; '0'
  FFF141D7  290C              blt.b   loc_FFF141E3  ; XREF OUT: 0xFFF141E3:loc_FFF141E3
  FFF141D9  755439            cmp     #39h, r4 ; '9'
  FFF141DC  2A07              bgt.b   loc_FFF141E3  ; XREF OUT: 0xFFF141E3:loc_FFF141E3
  FFF141DE  7145D0            add     #-30h, r4, r5
  FFF141E1  2E0F              bra.b   loc_FFF141F0  ; XREF OUT: 0xFFF141F0:loc_FFF141F0
loc_FFF141E3:
  ; XREF IN: 0xFFF141D7(Code_Near_Jump), 0xFFF141DC(Code_Near_Jump)
  FFF141E3  755441            cmp     #41h, r4 ; 'A'
  FFF141E6  290E              blt.b   loc_FFF141F4  ; XREF OUT: 0xFFF141F4:loc_FFF141F4
  FFF141E8  755444            cmp     #44h, r4 ; 'D'
  FFF141EB  2A09              bgt.b   loc_FFF141F4  ; XREF OUT: 0xFFF141F4:loc_FFF141F4
  FFF141ED  7145C9            add     #-37h, r4, r5
loc_FFF141F0:
  ; XREF IN: 0xFFF141E1(Code_Near_Jump)
  FFF141F0  C315              mov.b   r5, [r1]
  FFF141F2  2E16              bra.b   loc_FFF14208  ; XREF OUT: 0xFFF14208:loc_FFF14208
loc_FFF141F4:
  ; XREF IN: 0xFFF141E6(Code_Near_Jump), 0xFFF141EB(Code_Near_Jump)
  FFF141F4  75542A            cmp     #2Ah, r4 ; '*'
  FFF141F7  1E                bne.s   loc_FFF141FD  ; XREF OUT: 0xFFF141FD:loc_FFF141FD
  FFF141F8  F8140E            mov.b   #0Eh, [r1]
  FFF141FB  2E0D              bra.b   loc_FFF14208  ; XREF OUT: 0xFFF14208:loc_FFF14208
loc_FFF141FD:
  ; XREF IN: 0xFFF141F7(Code_Near_Jump)
  FFF141FD  755423            cmp     #23h, r4 ; '#'
  FFF14200  1D                bne.s   loc_FFF14205  ; XREF OUT: 0xFFF14205:loc_FFF14205
  FFF14201  F8140F            mov.b   #0Fh, [r1]
  FFF14204  0C                bra.s   loc_FFF14208  ; XREF OUT: 0xFFF14208:loc_FFF14208
loc_FFF14205:
  ; XREF IN: 0xFFF14200(Code_Near_Jump)
  FFF14205  F814FF            mov.b   #-1, [r1]
loc_FFF14208:
  ; XREF IN: 0xFFF141F2(Code_Near_Jump), 0xFFF141FB(Code_Near_Jump), 0xFFF14204(Code_Near_Jump)
  FFF14208  621F              add     #1, r15
  FFF1420A  6211              add     #1, r1
  FFF1420C  6212              add     #1, r2
loc_FFF1420E:
  ; XREF IN: 0xFFF141D0(Code_Near_Jump)
  FFF1420E  473F              cmp     r3, r15
  FFF14210  29C2              blt.b   loc_FFF141D2  ; XREF OUT: 0xFFF141D2:loc_FFF141D2
  FFF14212  02                rts
