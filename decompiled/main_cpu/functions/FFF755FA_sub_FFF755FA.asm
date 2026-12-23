; ============================================================================
; Function: sub_FFF755FA
; Address:  0xFFF755FA - 0xFFF7563D (size=67 bytes, chunks=1)
; ============================================================================

sub_FFF755FA:
  ; XREF IN: 0xFFF87DFC(Data_Offset)
  FFF755FA  AA2D              mov.l   24h[r2], r5
  FFF755FC  A924              mov.l   10h[r2], r4
  FFF755FE  752526            and     #26h, r5 ; '&'
  FFF75601  FB3A2401          mov.l   #124h, r3
  FFF75605  7C74              btst    #7, r4
  FFF75607  16                beq.s   loc_FFF7560D  ; XREF OUT: 0xFFF7560D:loc_FFF7560D
  FFF75608  FB3AB601          mov.l   #1B6h, r3
  FFF7560C  0B                bra.s   loc_FFF7560F  ; XREF OUT: 0xFFF7560F:loc_FFF7560F
loc_FFF7560D:
  ; XREF IN: 0xFFF75607(Code_Near_Jump)
  FFF7560D  7805              bset    #0, r5
loc_FFF7560F:
  ; XREF IN: 0xFFF7560C(Code_Near_Jump)
  FFF7560F  A81C              mov.l   4[r1], r4
  FFF75611  7C64              btst    #6, r4
  FFF75613  14                beq.s   loc_FFF75617  ; XREF OUT: 0xFFF75617:loc_FFF75617
  FFF75614  753349            or      #49h, r3 ; 'I'
loc_FFF75617:
  ; XREF IN: 0xFFF75613(Code_Near_Jump)
  FFF75617  7C15              btst    #1, r5
  FFF75619  14                beq.s   loc_FFF7561D  ; XREF OUT: 0xFFF7561D:loc_FFF7561D
  FFF7561A  7523C0            and     #-40h, r3
loc_FFF7561D:
  ; XREF IN: 0xFFF75619(Code_Near_Jump)
  FFF7561D  A01B              mov.l   r3, 4[r1]
  FFF7561F  5814              movu.b  [r1], r4
  FFF75621  6124              cmp     #2, r4
  FFF75623  1B                bne.s   loc_FFF75626  ; XREF OUT: 0xFFF75626:loc_FFF75626
  FFF75624  7845              bset    #4, r5
loc_FFF75626:
  ; XREF IN: 0xFFF75623(Code_Near_Jump)
  FFF75626  A21D              mov.l   r5, 24h[r1]
  FFF75628  E5210606          mov.l   18h[r2], 18h[r1]
  FFF7562C  E5210707          mov.l   1Ch[r2], 1Ch[r1]
  FFF75630  E5210808          mov.l   20h[r2], 20h[r1]
  FFF75634  B81D              movu.w  2[r1], r5
  FFF75636  65E5              or      #0Eh, r5
  FFF75638  901D              mov.w   r5, 2[r1]
  FFF7563A  6601              mov.l   #0, r1
  FFF7563C  02                rts
