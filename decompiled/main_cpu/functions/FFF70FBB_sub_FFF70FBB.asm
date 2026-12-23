; ============================================================================
; Function: sub_FFF70FBB
; Address:  0xFFF70FBB - 0xFFF71066 (size=171 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF70A1D (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF70C35 (sub_FFF70B3A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF706AD (sub_FFF706AD) [Code_Near_Call]
;   -> 0xFFF70636 (sub_FFF70636) [Code_Near_Call]
;   -> 0xFFF7030A (sub_FFF7030A) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70FBB:
  ; XREF IN: 0xFFF70A1D(Code_Near_Call), 0xFFF70C35(Code_Near_Call)
  FFF70FBB  6E67              pushm   r6-r7
  FFF70FBD  6040              sub     #4, sp
  FFF70FBF  6614              mov.l   #1, r4
  FFF70FC1  EF17              mov.l   r1, r7
  FFF70FC3  EF43              mov.l   r4, r3
  FFF70FC5  6602              mov.l   #0, r2
  FFF70FC7  754149            mov.l   #49h, r1 ; 'I'
  FFF70FCA  0522F4FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70FCE  711600            add     #0, r1, r6
  FFF70FD1  280A              bge.b   loc_FFF70FDB  ; XREF OUT: 0xFFF70FDB:loc_FFF70FDB
  FFF70FD3  FB12002F41C0      mov.l   #-3FBED100h, r1
  FFF70FD9  2E6F              bra.b   loc_FFF71048  ; XREF OUT: 0xFFF71048:loc_FFF71048
loc_FFF70FDB:
  ; XREF IN: 0xFFF70FD1(Code_Near_Jump)
  FFF70FDB  7542FE            mov.l   #-2, r2
  FFF70FDE  6691              mov.l   #9, r1
  FFF70FE0  05CDF6FF          bsr.a   sub_FFF706AD  ; XREF OUT: 0xFFF706AD:sub_FFF706AD
  FFF70FE4  6101              cmp     #0, r1
  FFF70FE6  2970              blt.b   loc_FFF71056  ; XREF OUT: 0xFFF71056:loc_FFF71056
  FFF70FE8  754110            mov.l   #10h, r1
  FFF70FEB  EF72              mov.l   r7, r2
  FFF70FED  0549F6FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF70FF1  711600            add     #0, r1, r6
  FFF70FF4  2815              bge.b   loc_FFF71009  ; XREF OUT: 0xFFF71009:loc_FFF71009
  FFF70FF6  754310            mov.l   #10h, r3
  FFF70FF9  6602              mov.l   #0, r2
  FFF70FFB  EF71              mov.l   r7, r1
  FFF70FFD  050DF3FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF71001  FB12004141C0      mov.l   #-3FBEBF00h, r1
  FFF71007  2E41              bra.b   loc_FFF71048  ; XREF OUT: 0xFFF71048:loc_FFF71048
loc_FFF71009:
  ; XREF IN: 0xFFF70FF4(Code_Near_Jump)
  FFF71009  710201            add     #4+var_3, sp, r2
  FFF7100C  6611              mov.l   #1, r1
  FFF7100E  0528F6FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF71012  711600            add     #0, r1, r6
  FFF71015  2815              bge.b   loc_FFF7102A  ; XREF OUT: 0xFFF7102A:loc_FFF7102A
  FFF71017  754310            mov.l   #10h, r3
  FFF7101A  6602              mov.l   #0, r2
  FFF7101C  EF71              mov.l   r7, r1
  FFF7101E  05ECF2FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF71022  FB12004B41C0      mov.l   #-3FBEB500h, r1
  FFF71028  2E20              bra.b   loc_FFF71048  ; XREF OUT: 0xFFF71048:loc_FFF71048
loc_FFF7102A:
  ; XREF IN: 0xFFF71015(Code_Near_Jump)
  FFF7102A  EF02              mov.l   sp, r2
  FFF7102C  6611              mov.l   #1, r1
  FFF7102E  0508F6FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF71032  711600            add     #0, r1, r6
  FFF71035  281C              bge.b   loc_FFF71051  ; XREF OUT: 0xFFF71051:loc_FFF71051
  FFF71037  754310            mov.l   #10h, r3
  FFF7103A  6602              mov.l   #0, r2
  FFF7103C  EF71              mov.l   r7, r1
  FFF7103E  05CCF2FF          bsr.a   sub_FFF7030A  ; XREF OUT: 0xFFF7030A:sub_FFF7030A
  FFF71042  FB12005341C0      mov.l   #-3FBEAD00h, r1
loc_FFF71048:
  ; XREF IN: 0xFFF70FD9(Code_Near_Jump), 0xFFF71007(Code_Near_Jump), 0xFFF71028(Code_Near_Jump)
  FFF71048  05FDF1FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7104C  EF61              mov.l   r6, r1
  FFF7104E  3F6703            rtsd    #0Ch, r6-r7
loc_FFF71051:
  ; XREF IN: 0xFFF71035(Code_Near_Jump)
  FFF71051  6601              mov.l   #0, r1
  FFF71053  3F6703            rtsd    #0Ch, r6-r7
loc_FFF71056:
  ; XREF IN: 0xFFF70FE6(Code_Near_Jump)
  FFF71056  FB12003741C0      mov.l   #-3FBEC900h, r1
  FFF7105C  05E9F1FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71060  FB16FE            mov.l   #-2, r1
  FFF71063  3F6703            rtsd    #0Ch, r6-r7
