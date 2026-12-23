; ============================================================================
; Function: sub_FFF71E5A
; Address:  0xFFF71E5A - 0xFFF71E82 (size=40 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF71DA8 (sub_FFF71DA8) [Code_Near_Call]
;   -> 0xFFF71E16 (sub_FFF71E16) [Code_Near_Call]
; ============================================================================

sub_FFF71E5A:
  FFF71E5A  FB42D42B0000      mov.l   #byte_2BD4, r4  ; XREF OUT: 0x00002BD4:byte_2BD4
  FFF71E60  EC45              mov.l   [r4], r5
  FFF71E62  6105              cmp     #0, r5
  FFF71E64  1C                bne.s   loc_FFF71E68  ; XREF OUT: 0xFFF71E68:loc_FFF71E68
  FFF71E65  3943FF            bsr.w   sub_FFF71DA8  ; XREF OUT: 0xFFF71DA8:sub_FFF71DA8
loc_FFF71E68:
  ; XREF IN: 0xFFF71E64(Code_Near_Jump)
  FFF71E68  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF71E6E  EC45              mov.l   [r4], r5
  FFF71E70  6105              cmp     #0, r5
  FFF71E72  18                bne.s   loc_FFF71E7A  ; XREF OUT: 0xFFF71E7A:loc_FFF71E7A
  FFF71E73  39A3FF            bsr.w   sub_FFF71E16  ; XREF OUT: 0xFFF71E16:sub_FFF71E16
  FFF71E76  6101              cmp     #0, r1
  FFF71E78  2905              blt.b   loc_FFF71E7D  ; XREF OUT: 0xFFF71E7D:loc_FFF71E7D
loc_FFF71E7A:
  ; XREF IN: 0xFFF71E72(Code_Near_Jump)
  FFF71E7A  6601              mov.l   #0, r1
  FFF71E7C  02                rts
loc_FFF71E7D:
  ; XREF IN: 0xFFF71E78(Code_Near_Jump)
  FFF71E7D  FB1AFCB9          mov.l   #-4604h, r1
  FFF71E81  02                rts
