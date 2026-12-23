; ============================================================================
; Function: sub_FFF49BDA
; Address:  0xFFF49BDA - 0xFFF49CAD (size=211 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A25 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF49BDA:
  ; XREF IN: 0xFFF49A25(Code_Near_Call)
  FFF49BDA  6E6A              pushm   r6-r10
  FFF49BDC  EF36              mov.l   r3, r6
  FFF49BDE  EF29              mov.l   r2, r9
  FFF49BE0  EF18              mov.l   r1, r8
  FFF49BE2  EF21              mov.l   r2, r1
  FFF49BE4  6693              mov.l   #9, r3
  FFF49BE6  754220            mov.l   #20h, r2 ; ' '
  FFF49BE9  7547FF            mov.l   #-1, r7
  FFF49BEC  7F88              sstr.b
  FFF49BEE  EF61              mov.l   r6, r1
  FFF49BF0  6623              mov.l   #2, r3
  FFF49BF2  EF72              mov.l   r7, r2
  FFF49BF4  7F88              sstr.b
  FFF49BF6  EF84              mov.l   r8, r4
  FFF49BF8  660A              mov.l   #0, r10
loc_FFF49BFA:
  ; XREF IN: 0xFFF49C09(Code_Near_Jump)
  FFF49BFA  5845              movu.b  [r4], r5
  FFF49BFC  75553E            cmp     #3Eh, r5 ; '>'
  FFF49BFF  200C              beq.b   loc_FFF49C0B  ; XREF OUT: 0xFFF49C0B:loc_FFF49C0B
  FFF49C01  621A              add     #1, r10
  FFF49C03  5BAA              movu.b  r10, r10
  FFF49C05  6214              add     #1, r4
  FFF49C07  61AA              cmp     #0Ah, r10
  FFF49C09  29F1              blt.b   loc_FFF49BFA  ; XREF OUT: 0xFFF49BFA:loc_FFF49BFA
loc_FFF49C0B:
  ; XREF IN: 0xFFF49BFF(Code_Near_Jump)
  FFF49C0B  611A              cmp     #1, r10
  FFF49C0D  2805              bge.b   loc_FFF49C12  ; XREF OUT: 0xFFF49C12:loc_FFF49C12
  FFF49C0F  389900            bra.w   loc_FFF49CA8  ; XREF OUT: 0xFFF49CA8:loc_FFF49CA8
loc_FFF49C12:
  ; XREF IN: 0xFFF49C0D(Code_Near_Jump)
  FFF49C12  619A              cmp     #9, r10
  FFF49C14  2B05              ble.b   loc_FFF49C19  ; XREF OUT: 0xFFF49C19:loc_FFF49C19
  FFF49C16  389200            bra.w   loc_FFF49CA8  ; XREF OUT: 0xFFF49CA8:loc_FFF49CA8
loc_FFF49C19:
  ; XREF IN: 0xFFF49C14(Code_Near_Jump)
  FFF49C19  611A              cmp     #1, r10
  FFF49C1B  18                bne.s   loc_FFF49C23  ; XREF OUT: 0xFFF49C23:loc_FFF49C23
  FFF49C1C  5885              movu.b  [r8], r5
  FFF49C1E  75552D            cmp     #2Dh, r5 ; '-'
  FFF49C21  204F              beq.b   loc_FFF49C70  ; XREF OUT: 0xFFF49C70:loc_FFF49C70
loc_FFF49C23:
  ; XREF IN: 0xFFF49C1B(Code_Near_Jump)
  FFF49C23  EFA3              mov.l   r10, r3
  FFF49C25  EF82              mov.l   r8, r2
  FFF49C27  EF91              mov.l   r9, r1
  FFF49C29  613A              cmp     #3, r10
  FFF49C2B  2806              bge.b   loc_FFF49C31  ; XREF OUT: 0xFFF49C31:loc_FFF49C31
  FFF49C2D  7F8F              smovf
  FFF49C2F  2E3E              bra.b   loc_FFF49C6D  ; XREF OUT: 0xFFF49C6D:loc_FFF49C6D
loc_FFF49C31:
  ; XREF IN: 0xFFF49C2B(Code_Near_Jump)
  FFF49C31  7F8F              smovf
  FFF49C33  6604              mov.l   #0, r4
  FFF49C35  0A                bra.s   loc_FFF49C3F  ; XREF OUT: 0xFFF49C3F:loc_FFF49C3F
loc_FFF49C36:
  ; XREF IN: 0xFFF49C43(Code_Near_Jump)
  FFF49C36  FEC485            movu.b  [r4, r8], r5
  FFF49C39  75552D            cmp     #2Dh, r5 ; '-'
  FFF49C3C  11                beq.s   loc_FFF49C45  ; XREF OUT: 0xFFF49C45:loc_FFF49C45
  FFF49C3D  6214              add     #1, r4
loc_FFF49C3F:
  ; XREF IN: 0xFFF49C35(Code_Near_Jump)
  FFF49C3F  5B44              movu.b  r4, r4
  FFF49C41  47A4              cmp     r10, r4
  FFF49C43  29F3              blt.b   loc_FFF49C36  ; XREF OUT: 0xFFF49C36:loc_FFF49C36
loc_FFF49C45:
  ; XREF IN: 0xFFF49C3C(Code_Near_Jump)
  FFF49C45  474A              cmp     r4, r10
  FFF49C47  2026              beq.b   loc_FFF49C6D  ; XREF OUT: 0xFFF49C6D:loc_FFF49C6D
  FFF49C49  FF228A            add     r8, r10, r2
  FFF49C4C  7125FE            add     #-2, r2, r5
  FFF49C4F  5853              movu.b  [r5], r3
  FFF49C51  75532D            cmp     #2Dh, r3 ; '-'
  FFF49C54  1F                bne.s   loc_FFF49C5B  ; XREF OUT: 0xFFF49C5B:loc_FFF49C5B
  FFF49C55  6012              sub     #1, r2
  FFF49C57  C026              mov.b   [r2], [r6]
  FFF49C59  2E17              bra.b   loc_FFF49C70  ; XREF OUT: 0xFFF49C70:loc_FFF49C70
loc_FFF49C5B:
  ; XREF IN: 0xFFF49C54(Code_Near_Jump)
  FFF49C5B  7125FD            add     #-3, r2, r5
  FFF49C5E  5854              movu.b  [r5], r4
  FFF49C60  75542D            cmp     #2Dh, r4 ; '-'
  FFF49C63  210D              bne.b   loc_FFF49C70  ; XREF OUT: 0xFFF49C70:loc_FFF49C70
  FFF49C65  C363              mov.b   r3, [r6]
  FFF49C67  6012              sub     #1, r2
  FFF49C69  C42601            mov.b   [r2], 1[r6]
  FFF49C6C  0C                bra.s   loc_FFF49C70  ; XREF OUT: 0xFFF49C70:loc_FFF49C70
loc_FFF49C6D:
  ; XREF IN: 0xFFF49C2F(Code_Near_Jump), 0xFFF49C47(Code_Near_Jump)
  FFF49C6D  F86430            mov.b   #30h, [r6] ; '0'
loc_FFF49C70:
  ; XREF IN: 0xFFF49C21(Code_Near_Jump), 0xFFF49C59(Code_Near_Jump), 0xFFF49C63(Code_Near_Jump), 0xFFF49C6C(Code_Near_Jump)
  FFF49C70  B06C              movu.b  1[r6], r4
  FFF49C72  5865              movu.b  [r6], r5
  FFF49C74  7554FF            cmp     #-1, r4
  FFF49C77  2116              bne.b   loc_FFF49C8D  ; XREF OUT: 0xFFF49C8D:loc_FFF49C8D
  FFF49C79  755530            cmp     #30h, r5 ; '0'
  FFF49C7C  2907              blt.b   loc_FFF49C83  ; XREF OUT: 0xFFF49C83:loc_FFF49C83
  FFF49C7E  755539            cmp     #39h, r5 ; '9'
  FFF49C81  2B24              ble.b   loc_FFF49CA5  ; XREF OUT: 0xFFF49CA5:loc_FFF49CA5
loc_FFF49C83:
  ; XREF IN: 0xFFF49C7C(Code_Near_Jump)
  FFF49C83  755541            cmp     #41h, r5 ; 'A'
  FFF49C86  2907              blt.b   loc_FFF49C8D  ; XREF OUT: 0xFFF49C8D:loc_FFF49C8D
  FFF49C88  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF49C8B  2B1A              ble.b   loc_FFF49CA5  ; XREF OUT: 0xFFF49CA5:loc_FFF49CA5
loc_FFF49C8D:
  ; XREF IN: 0xFFF49C77(Code_Near_Jump), 0xFFF49C86(Code_Near_Jump)
  FFF49C8D  755531            cmp     #31h, r5 ; '1'
  FFF49C90  210C              bne.b   loc_FFF49C9C  ; XREF OUT: 0xFFF49C9C:loc_FFF49C9C
  FFF49C92  755430            cmp     #30h, r4 ; '0'
  FFF49C95  2907              blt.b   loc_FFF49C9C  ; XREF OUT: 0xFFF49C9C:loc_FFF49C9C
  FFF49C97  755435            cmp     #35h, r4 ; '5'
  FFF49C9A  2B0B              ble.b   loc_FFF49CA5  ; XREF OUT: 0xFFF49CA5:loc_FFF49CA5
loc_FFF49C9C:
  ; XREF IN: 0xFFF49C90(Code_Near_Jump), 0xFFF49C95(Code_Near_Jump)
  FFF49C9C  EF61              mov.l   r6, r1
  FFF49C9E  6623              mov.l   #2, r3
  FFF49CA0  7542FF            mov.l   #-1, r2
  FFF49CA3  7F88              sstr.b
loc_FFF49CA5:
  ; XREF IN: 0xFFF49C81(Code_Near_Jump), 0xFFF49C8B(Code_Near_Jump), 0xFFF49C9A(Code_Near_Jump)
  FFF49CA5  71A701            add     #1, r10, r7
loc_FFF49CA8:
  ; XREF IN: 0xFFF49C0F(Code_Near_Jump), 0xFFF49C16(Code_Near_Jump)
  FFF49CA8  5B71              movu.b  r7, r1
  FFF49CAA  3F6A05            rtsd    #14h, r6-r10
