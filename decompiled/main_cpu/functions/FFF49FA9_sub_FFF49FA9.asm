; ============================================================================
; Function: sub_FFF49FA9
; Address:  0xFFF49FA9 - 0xFFF4A051 (size=168 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49AAA (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF49FA9:
  ; XREF IN: 0xFFF49AAA(Code_Near_Call)
  FFF49FA9  6E68              pushm   r6-r8
  FFF49FAB  EF24              mov.l   r2, r4
  FFF49FAD  6602              mov.l   #0, r2
  FFF49FAF  EF17              mov.l   r1, r7
  FFF49FB1  EF21              mov.l   r2, r1
  FFF49FB3  EF28              mov.l   r2, r8
  FFF49FB5  EF23              mov.l   r2, r3
  FFF49FB7  F842FFFFFF7F      mov.l   #7FFFFFFFh, [r4]
  FFF49FBD  7546FF            mov.l   #-1, r6
loc_FFF49FC0:
  ; XREF IN: 0xFFF4A049(Code_Near_Jump)
  FFF49FC0  587F              movu.b  [r7], r15
  FFF49FC2  61DF              cmp     #0Dh, r15
  FFF49FC4  201A              beq.b   loc_FFF49FDE  ; XREF OUT: 0xFFF49FDE:loc_FFF49FDE
  FFF49FC6  755F2F            cmp     #2Fh, r15 ; '/'
  FFF49FC9  201A              beq.b   loc_FFF49FE3  ; XREF OUT: 0xFFF49FE3:loc_FFF49FE3
  FFF49FCB  755F41            cmp     #41h, r15 ; 'A'
  FFF49FCE  2019              beq.b   loc_FFF49FE7  ; XREF OUT: 0xFFF49FE7:loc_FFF49FE7
  FFF49FD0  755F3D            cmp     #3Dh, r15 ; '='
  FFF49FD3  201B              beq.b   loc_FFF49FEE  ; XREF OUT: 0xFFF49FEE:loc_FFF49FEE
  FFF49FD5  5B33              movu.b  r3, r3
  FFF49FD7  755F2D            cmp     #2Dh, r15 ; '-'
  FFF49FDA  201E              beq.b   loc_FFF49FF8  ; XREF OUT: 0xFFF49FF8:loc_FFF49FF8
  FFF49FDC  2E28              bra.b   loc_FFF4A004  ; XREF OUT: 0xFFF4A004:loc_FFF4A004
loc_FFF49FDE:
  ; XREF IN: 0xFFF49FC4(Code_Near_Jump)
  FFF49FDE  75412D            mov.l   #2Dh, r1 ; '-'
  FFF49FE1  2E5A              bra.b   loc_FFF4A03B  ; XREF OUT: 0xFFF4A03B:loc_FFF4A03B
loc_FFF49FE3:
  ; XREF IN: 0xFFF49FC9(Code_Near_Jump)
  FFF49FE3  6613              mov.l   #1, r3
  FFF49FE5  2E56              bra.b   loc_FFF4A03B  ; XREF OUT: 0xFFF4A03B:loc_FFF4A03B
loc_FFF49FE7:
  ; XREF IN: 0xFFF49FCE(Code_Near_Jump)
  FFF49FE7  5B33              movu.b  r3, r3
  FFF49FE9  6113              cmp     #1, r3
  FFF49FEB  11                beq.s   loc_FFF49FF4  ; XREF OUT: 0xFFF49FF4:loc_FFF49FF4
  FFF49FEC  2E4D              bra.b   loc_FFF4A039  ; XREF OUT: 0xFFF4A039:loc_FFF4A039
loc_FFF49FEE:
  ; XREF IN: 0xFFF49FD3(Code_Near_Jump)
  FFF49FEE  5B33              movu.b  r3, r3
  FFF49FF0  6123              cmp     #2, r3
  FFF49FF2  2147              bne.b   loc_FFF4A039  ; XREF OUT: 0xFFF4A039:loc_FFF4A039
loc_FFF49FF4:
  ; XREF IN: 0xFFF49FEB(Code_Near_Jump)
  FFF49FF4  6213              add     #1, r3
  FFF49FF6  2E45              bra.b   loc_FFF4A03B  ; XREF OUT: 0xFFF4A03B:loc_FFF4A03B
loc_FFF49FF8:
  ; XREF IN: 0xFFF49FDA(Code_Near_Jump)
  FFF49FF8  6133              cmp     #3, r3
  FFF49FFA  213F              bne.b   loc_FFF4A039  ; XREF OUT: 0xFFF4A039:loc_FFF4A039
  FFF49FFC  6213              add     #1, r3
  FFF49FFE  6602              mov.l   #0, r2
  FFF4A000  6618              mov.l   #1, r8
  FFF4A002  2E39              bra.b   loc_FFF4A03B  ; XREF OUT: 0xFFF4A03B:loc_FFF4A03B
loc_FFF4A004:
  ; XREF IN: 0xFFF49FDC(Code_Near_Jump)
  FFF4A004  6133              cmp     #3, r3
  FFF4A006  2933              blt.b   loc_FFF4A039  ; XREF OUT: 0xFFF4A039:loc_FFF4A039
  FFF4A008  755F30            cmp     #30h, r15 ; '0'
  FFF4A00B  292E              blt.b   loc_FFF4A039  ; XREF OUT: 0xFFF4A039:loc_FFF4A039
  FFF4A00D  755F39            cmp     #39h, r15 ; '9'
  FFF4A010  2A29              bgt.b   loc_FFF4A039  ; XREF OUT: 0xFFF4A039:loc_FFF4A039
  FFF4A012  6133              cmp     #3, r3
  FFF4A014  1B                bne.s   loc_FFF4A017  ; XREF OUT: 0xFFF4A017:loc_FFF4A017
  FFF4A015  6602              mov.l   #0, r2
loc_FFF4A017:
  ; XREF IN: 0xFFF4A014(Code_Near_Jump)
  FFF4A017  EF25              mov.l   r2, r5
  FFF4A019  63A5              mul     #0Ah, r5
  FFF4A01B  4BF5              add     r15, r5
  FFF4A01D  7152D0            add     #-30h, r5, r2
  FFF4A020  6213              add     #1, r3
  FFF4A022  5B33              movu.b  r3, r3
  FFF4A024  6193              cmp     #9, r3
  FFF4A026  2915              blt.b   loc_FFF4A03B  ; XREF OUT: 0xFFF4A03B:loc_FFF4A03B
  FFF4A028  6108              cmp     #0, r8
  FFF4A02A  13                beq.s   loc_FFF4A02D  ; XREF OUT: 0xFFF4A02D:loc_FFF4A02D
  FFF4A02B  7E12              neg     r2
loc_FFF4A02D:
  ; XREF IN: 0xFFF4A02A(Code_Near_Jump)
  FFF4A02D  EF25              mov.l   r2, r5
  FFF4A02F  63A5              mul     #0Ah, r5
  FFF4A031  7116F8            add     #-8, r1, r6
  FFF4A034  E345              mov.l   r5, [r4]
  FFF4A036  5B66              movu.b  r6, r6
  FFF4A038  0B                bra.s   loc_FFF4A03B  ; XREF OUT: 0xFFF4A03B:loc_FFF4A03B
loc_FFF4A039:
  ; XREF IN: 0xFFF49FEC(Code_Near_Jump), 0xFFF49FF2(Code_Near_Jump), 0xFFF49FFA(Code_Near_Jump), 0xFFF4A006(Code_Near_Jump), 0xFFF4A00B(Code_Near_Jump), 0xFFF4A010(Code_Near_Jump)
  FFF4A039  6603              mov.l   #0, r3
loc_FFF4A03B:
  ; XREF IN: 0xFFF49FE1(Code_Near_Jump), 0xFFF49FE5(Code_Near_Jump), 0xFFF49FF6(Code_Near_Jump), 0xFFF4A002(Code_Near_Jump), 0xFFF4A026(Code_Near_Jump), 0xFFF4A038(Code_Near_Jump)
  FFF4A03B  6211              add     #1, r1
  FFF4A03D  5B11              movu.b  r1, r1
  FFF4A03F  6217              add     #1, r7
  FFF4A041  75512D            cmp     #2Dh, r1 ; '-'
  FFF4A044  2808              bge.b   loc_FFF4A04C  ; XREF OUT: 0xFFF4A04C:loc_FFF4A04C
  FFF4A046  7556FF            cmp     #-1, r6
  FFF4A049  3A77FF            beq.w   loc_FFF49FC0  ; XREF OUT: 0xFFF49FC0:loc_FFF49FC0
loc_FFF4A04C:
  ; XREF IN: 0xFFF4A044(Code_Near_Jump)
  FFF4A04C  EF61              mov.l   r6, r1
  FFF4A04E  3F6803            rtsd    #0Ch, r6-r8
