; ============================================================================
; Function: sub_FFF46635
; Address:  0xFFF46635 - 0xFFF46690 (size=91 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF46588 (sub_FFF4655C) [Code_Near_Call]
;   <- 0xFFF465AD (sub_FFF4655C) [Code_Near_Call]
; ============================================================================

sub_FFF46635:
  ; XREF IN: 0xFFF46588(Code_Near_Call), 0xFFF465AD(Code_Near_Call)
  FFF46635  5815              movu.b  [r1], r5
  FFF46637  EF14              mov.l   r1, r4
  FFF46639  755540            cmp     #40h, r5 ; '@'
  FFF4663C  2013              beq.b   loc_FFF4664F  ; XREF OUT: 0xFFF4664F:loc_FFF4664F
  FFF4663E  755541            cmp     #41h, r5 ; 'A'
  FFF46641  201D              beq.b   loc_FFF4665E  ; XREF OUT: 0xFFF4665E:loc_FFF4665E
  FFF46643  755542            cmp     #42h, r5 ; 'B'
  FFF46646  2027              beq.b   loc_FFF4666D  ; XREF OUT: 0xFFF4666D:loc_FFF4666D
  FFF46648  755543            cmp     #43h, r5 ; 'C'
  FFF4664B  2031              beq.b   loc_FFF4667C  ; XREF OUT: 0xFFF4667C:loc_FFF4667C
  FFF4664D  2E3D              bra.b   loc_FFF4668A  ; XREF OUT: 0xFFF4668A:loc_FFF4668A
loc_FFF4664F:
  ; XREF IN: 0xFFF4663C(Code_Near_Jump)
  FFF4664F  FB12E6DC0000      mov.l   #byte_DCE6, r1  ; XREF OUT: 0x0000DCE6:byte_DCE6
  FFF46655  714201            add     #1, r4, r2
  FFF46658  6653              mov.l   #5, r3
  FFF4665A  7F8F              smovf
  FFF4665C  2E31              bra.b   loc_FFF4668D  ; XREF OUT: 0xFFF4668D:loc_FFF4668D
loc_FFF4665E:
  ; XREF IN: 0xFFF46641(Code_Near_Jump)
  FFF4665E  FB12EBDC0000      mov.l   #byte_DCEB, r1  ; XREF OUT: 0x0000DCEB:byte_DCEB
  FFF46664  714201            add     #1, r4, r2
  FFF46667  6653              mov.l   #5, r3
  FFF46669  7F8F              smovf
  FFF4666B  2E22              bra.b   loc_FFF4668D  ; XREF OUT: 0xFFF4668D:loc_FFF4668D
loc_FFF4666D:
  ; XREF IN: 0xFFF46646(Code_Near_Jump)
  FFF4666D  FB12F0DC0000      mov.l   #byte_DCF0, r1  ; XREF OUT: 0x0000DCF0:byte_DCF0
  FFF46673  714201            add     #1, r4, r2
  FFF46676  6653              mov.l   #5, r3
  FFF46678  7F8F              smovf
  FFF4667A  2E13              bra.b   loc_FFF4668D  ; XREF OUT: 0xFFF4668D:loc_FFF4668D
loc_FFF4667C:
  ; XREF IN: 0xFFF4664B(Code_Near_Jump)
  FFF4667C  FB12F5DC0000      mov.l   #byte_DCF5, r1  ; XREF OUT: 0x0000DCF5:byte_DCF5
  FFF46682  714201            add     #1, r4, r2
  FFF46685  6653              mov.l   #5, r3
  FFF46687  7F8F              smovf
  FFF46689  0C                bra.s   loc_FFF4668D  ; XREF OUT: 0xFFF4668D:loc_FFF4668D
loc_FFF4668A:
  ; XREF IN: 0xFFF4664D(Code_Near_Jump)
  FFF4668A  6611              mov.l   #1, r1
  FFF4668C  02                rts
loc_FFF4668D:
  ; XREF IN: 0xFFF4665C(Code_Near_Jump), 0xFFF4666B(Code_Near_Jump), 0xFFF4667A(Code_Near_Jump), 0xFFF46689(Code_Near_Jump)
  FFF4668D  6601              mov.l   #0, r1
  FFF4668F  02                rts
