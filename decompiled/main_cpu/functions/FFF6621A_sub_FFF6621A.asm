; ============================================================================
; Function: sub_FFF6621A
; Address:  0xFFF6621A - 0xFFF66250 (size=54 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
; ============================================================================

sub_FFF6621A:
  FFF6621A  7EA6              push.l  r6
  FFF6621C  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF66222  5845              movu.b  [r4], r5
  FFF66224  6606              mov.l   #0, r6
  FFF66226  6105              cmp     #0, r5
  FFF66228  2123              bne.b   loc_FFF6624B  ; XREF OUT: 0xFFF6624B:loc_FFF6624B
  FFF6622A  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF66230  5845              movu.b  [r4], r5
  FFF66232  6105              cmp     #0, r5
  FFF66234  2117              bne.b   loc_FFF6624B  ; XREF OUT: 0xFFF6624B:loc_FFF6624B
  FFF66236  05B9E3FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF6623A  6101              cmp     #0, r1
  FFF6623C  2A0F              bgt.b   loc_FFF6624B  ; XREF OUT: 0xFFF6624B:loc_FFF6624B
  FFF6623E  FB421A1C0100      mov.l   #byte_11C1A, r4  ; XREF OUT: 0x00011C1A:byte_11C1A
  FFF66244  5845              movu.b  [r4], r5
  FFF66246  6105              cmp     #0, r5
  FFF66248  1B                bne.s   loc_FFF6624B  ; XREF OUT: 0xFFF6624B:loc_FFF6624B
  FFF66249  6616              mov.l   #1, r6
loc_FFF6624B:
  ; XREF IN: 0xFFF66228(Code_Near_Jump), 0xFFF66234(Code_Near_Jump), 0xFFF6623C(Code_Near_Jump), 0xFFF66248(Code_Near_Jump)
  FFF6624B  EF61              mov.l   r6, r1
  FFF6624D  3F6601            rtsd    #4, r6-r6
