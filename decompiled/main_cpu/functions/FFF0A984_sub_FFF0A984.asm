; ============================================================================
; Function: sub_FFF0A984
; Address:  0xFFF0A984 - 0xFFF0A9AF (size=43 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0A5E1 (sub_FFF0A5E1) [Code_Near_Call]
; ============================================================================

sub_FFF0A984:
  ; XREF IN: 0xFFF7DD5C(Data_Offset), 0xFFF7DD6C(Data_Offset)
  FFF0A984  7EA6              push.l  r6
  FFF0A986  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A98C  B0C5              movu.b  2[r4], r5
  FFF0A98E  6616              mov.l   #1, r6
  FFF0A990  6115              cmp     #1, r5
  FFF0A992  2A18              bgt.b   loc_FFF0A9AA  ; XREF OUT: 0xFFF0A9AA:loc_FFF0A9AA
  FFF0A994  394DFC            bsr.w   sub_FFF0A5E1  ; XREF OUT: 0xFFF0A5E1:sub_FFF0A5E1
  FFF0A997  6606              mov.l   #0, r6
  FFF0A999  6101              cmp     #0, r1
  FFF0A99B  200F              beq.b   loc_FFF0A9AA  ; XREF OUT: 0xFFF0A9AA:loc_FFF0A9AA
  FFF0A99D  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A9A3  B0C5              movu.b  2[r4], r5
  FFF0A9A5  6115              cmp     #1, r5
  FFF0A9A7  1B                bne.s   loc_FFF0A9AA  ; XREF OUT: 0xFFF0A9AA:loc_FFF0A9AA
  FFF0A9A8  6616              mov.l   #1, r6
loc_FFF0A9AA:
  ; XREF IN: 0xFFF0A992(Code_Near_Jump), 0xFFF0A99B(Code_Near_Jump), 0xFFF0A9A7(Code_Near_Jump)
  FFF0A9AA  EF61              mov.l   r6, r1
  FFF0A9AC  3F6601            rtsd    #4, r6-r6
