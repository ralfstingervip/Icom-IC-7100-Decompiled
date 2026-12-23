; ============================================================================
; Function: sub_FFF0A830
; Address:  0xFFF0A830 - 0xFFF0A84B (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0A830:
  ; XREF IN: 0xFFF7DB5C(Data_Offset)
  FFF0A830  7EA6              push.l  r6
  FFF0A832  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A838  6616              mov.l   #1, r6
  FFF0A83A  F457              btst    #7, [r5].b
  FFF0A83C  1A                bne.s   loc_FFF0A846  ; XREF OUT: 0xFFF0A846:loc_FFF0A846
  FFF0A83D  056D8D03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A841  6101              cmp     #0, r1
  FFF0A843  1B                bne.s   loc_FFF0A846  ; XREF OUT: 0xFFF0A846:loc_FFF0A846
  FFF0A844  6606              mov.l   #0, r6
loc_FFF0A846:
  ; XREF IN: 0xFFF0A83C(Code_Near_Jump), 0xFFF0A843(Code_Near_Jump)
  FFF0A846  EF61              mov.l   r6, r1
  FFF0A848  3F6601            rtsd    #4, r6-r6
