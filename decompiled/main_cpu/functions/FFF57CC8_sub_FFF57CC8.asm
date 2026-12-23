; ============================================================================
; Function: sub_FFF57CC8
; Address:  0xFFF57CC8 - 0xFFF57D52 (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BF9A (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF57CC8:
  ; XREF IN: 0xFFF1BF9A(Code_Near_Call)
  FFF57CC8  6664              mov.l   #6, r4
  FFF57CCA  FB52C40F0000      mov.l   #byte_FC4, r5  ; XREF OUT: 0x00000FC4:byte_FC4
loc_FFF57CD0:
  ; XREF IN: 0xFFF57CD8(Code_Near_Jump)
  FFF57CD0  F85400            mov.b   #0, [r5]
  FFF57CD3  715574            add     #74h, r5, r5 ; 't'
  FFF57CD6  6014              sub     #1, r4
  FFF57CD8  21F8              bne.b   loc_FFF57CD0  ; XREF OUT: 0xFFF57CD0:loc_FFF57CD0
  FFF57CDA  6605              mov.l   #0, r5
  FFF57CDC  FB427C120000      mov.l   #byte_127C, r4  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CE2  D345              mov.w   r5, [r4]
  FFF57CE4  80C5              mov.b   r5, 2[r4]
  FFF57CE6  FB4211F70000      mov.l   #byte_F711, r4  ; XREF OUT: 0x0000F711:byte_F711
  FFF57CEC  C345              mov.b   r5, [r4]
  FFF57CEE  FB4212F70000      mov.l   #byte_F712, r4  ; XREF OUT: 0x0000F712:byte_F712
  FFF57CF4  C345              mov.b   r5, [r4]
  FFF57CF6  FB4213F70000      mov.l   #byte_F713, r4  ; XREF OUT: 0x0000F713:byte_F713
  FFF57CFC  C345              mov.b   r5, [r4]
  FFF57CFE  FB4214F70000      mov.l   #byte_F714, r4  ; XREF OUT: 0x0000F714:byte_F714
  FFF57D04  C345              mov.b   r5, [r4]
  FFF57D06  FB4215F70000      mov.l   #byte_F715, r4  ; XREF OUT: 0x0000F715:byte_F715
  FFF57D0C  C345              mov.b   r5, [r4]
  FFF57D0E  FB4216F70000      mov.l   #byte_F716, r4  ; XREF OUT: 0x0000F716:byte_F716
  FFF57D14  C345              mov.b   r5, [r4]
  FFF57D16  FB4217F70000      mov.l   #byte_F717, r4  ; XREF OUT: 0x0000F717:byte_F717
  FFF57D1C  C345              mov.b   r5, [r4]
  FFF57D1E  FB4218F70000      mov.l   #byte_F718, r4  ; XREF OUT: 0x0000F718:byte_F718
  FFF57D24  C345              mov.b   r5, [r4]
  FFF57D26  FB4219F70000      mov.l   #byte_F719, r4  ; XREF OUT: 0x0000F719:byte_F719
  FFF57D2C  C345              mov.b   r5, [r4]
  FFF57D2E  FB521CF70000      mov.l   #byte_F71C, r5  ; XREF OUT: 0x0000F71C:byte_F71C
  FFF57D34  6654              mov.l   #5, r4
  FFF57D36  6603              mov.l   #0, r3
loc_FFF57D38:
  ; XREF IN: 0xFFF57D3D(Code_Near_Jump)
  FFF57D38  FD2053            mov.b   r3, [r5+]
  FFF57D3B  6014              sub     #1, r4
  FFF57D3D  21FB              bne.b   loc_FFF57D38  ; XREF OUT: 0xFFF57D38:loc_FFF57D38
  FFF57D3F  6605              mov.l   #0, r5
  FFF57D41  FB421AF70000      mov.l   #byte_F71A, r4  ; XREF OUT: 0x0000F71A:byte_F71A
  FFF57D47  C345              mov.b   r5, [r4]
  FFF57D49  FB421BF70000      mov.l   #byte_F71B, r4  ; XREF OUT: 0x0000F71B:byte_F71B
  FFF57D4F  C345              mov.b   r5, [r4]
  FFF57D51  02                rts
