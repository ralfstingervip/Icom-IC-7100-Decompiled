; ============================================================================
; Function: sub_FFF5FA80
; Address:  0xFFF5FA80 - 0xFFF5FAB7 (size=55 bytes, chunks=1)
; ============================================================================

sub_FFF5FA80:
  FFF5FA80  7701000002        cmp     #20000h, r1
  FFF5FA85  2123              bne.b   loc_FFF5FAA8  ; XREF OUT: 0xFFF5FAA8:loc_FFF5FAA8
  FFF5FA87  7D12              btst    #11h, r2
  FFF5FA89  201F              beq.b   loc_FFF5FAA8  ; XREF OUT: 0xFFF5FAA8:loc_FFF5FAA8
  FFF5FA8B  7702010002        cmp     #20001h, r2
  FFF5FA90  201C              beq.b   loc_FFF5FAAC  ; XREF OUT: 0xFFF5FAAC:loc_FFF5FAAC
  FFF5FA92  7702020002        cmp     #20002h, r2
  FFF5FA97  2015              beq.b   loc_FFF5FAAC  ; XREF OUT: 0xFFF5FAAC:loc_FFF5FAAC
  FFF5FA99  7702000002        cmp     #20000h, r2
  FFF5FA9E  1A                bne.s   loc_FFF5FAA8  ; XREF OUT: 0xFFF5FAA8:loc_FFF5FAA8
  FFF5FA9F  FB429C170000      mov.l   #byte_179C, r4  ; XREF OUT: 0x0000179C:byte_179C
  FFF5FAA5  EC41              mov.l   [r4], r1
  FFF5FAA7  02                rts
loc_FFF5FAA8:
  ; XREF IN: 0xFFF5FA85(Code_Near_Jump), 0xFFF5FA89(Code_Near_Jump), 0xFFF5FA9E(Code_Near_Jump)
  FFF5FAA8  FB16FF            mov.l   #-1, r1
  FFF5FAAB  02                rts
loc_FFF5FAAC:
  ; XREF IN: 0xFFF5FA90(Code_Near_Jump), 0xFFF5FA97(Code_Near_Jump)
  FFF5FAAC  FB429C170000      mov.l   #byte_179C, r4  ; XREF OUT: 0x0000179C:byte_179C
  FFF5FAB2  E342              mov.l   r2, [r4]
  FFF5FAB4  6601              mov.l   #0, r1
  FFF5FAB6  02                rts
