; ============================================================================
; Function: sub_FFF3BE33
; Address:  0xFFF3BE33 - 0xFFF3BE6C (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21B5B (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41BA4 (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF3BE33:
  ; XREF IN: 0xFFF21B5B(Code_Near_Call), 0xFFF41BA4(Code_Near_Call)
  FFF3BE33  5F11              movu.w  r1, r1
  FFF3BE35  6614              mov.l   #1, r4
  FFF3BE37  75514F            cmp     #4Fh, r1 ; 'O'
  FFF3BE3A  202D              beq.b   loc_FFF3BE67  ; XREF OUT: 0xFFF3BE67:loc_FFF3BE67
  FFF3BE3C  755150            cmp     #50h, r1 ; 'P'
  FFF3BE3F  2028              beq.b   loc_FFF3BE67  ; XREF OUT: 0xFFF3BE67:loc_FFF3BE67
  FFF3BE41  755151            cmp     #51h, r1 ; 'Q'
  FFF3BE44  2023              beq.b   loc_FFF3BE67  ; XREF OUT: 0xFFF3BE67:loc_FFF3BE67
  FFF3BE46  755152            cmp     #52h, r1 ; 'R'
  FFF3BE49  201E              beq.b   loc_FFF3BE67  ; XREF OUT: 0xFFF3BE67:loc_FFF3BE67
  FFF3BE4B  755153            cmp     #53h, r1 ; 'S'
  FFF3BE4E  2019              beq.b   loc_FFF3BE67  ; XREF OUT: 0xFFF3BE67:loc_FFF3BE67
  FFF3BE50  755126            cmp     #26h, r1 ; '&'
  FFF3BE53  2116              bne.b   loc_FFF3BE69  ; XREF OUT: 0xFFF3BE69:loc_FFF3BE69
  FFF3BE55  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF3BE5B  5C35              movu.w  [r3], r5
  FFF3BE5D  755545            cmp     #45h, r5 ; 'E'
  FFF3BE60  2909              blt.b   loc_FFF3BE69  ; XREF OUT: 0xFFF3BE69:loc_FFF3BE69
  FFF3BE62  755552            cmp     #52h, r5 ; 'R'
  FFF3BE65  2A04              bgt.b   loc_FFF3BE69  ; XREF OUT: 0xFFF3BE69:loc_FFF3BE69
loc_FFF3BE67:
  ; XREF IN: 0xFFF3BE3A(Code_Near_Jump), 0xFFF3BE3F(Code_Near_Jump), 0xFFF3BE44(Code_Near_Jump), 0xFFF3BE49(Code_Near_Jump), 0xFFF3BE4E(Code_Near_Jump)
  FFF3BE67  6604              mov.l   #0, r4
loc_FFF3BE69:
  ; XREF IN: 0xFFF3BE53(Code_Near_Jump), 0xFFF3BE60(Code_Near_Jump), 0xFFF3BE65(Code_Near_Jump)
  FFF3BE69  EF41              mov.l   r4, r1
  FFF3BE6B  02                rts
