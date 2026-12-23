; ============================================================================
; Function: sub_FFF221E4
; Address:  0xFFF221E4 - 0xFFF22226 (size=66 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A950 (sub_FFF2A950) [Code_Near_Call]
; ============================================================================

sub_FFF221E4:
  ; XREF IN: 0xFFF221C0(Data_Offset)
  FFF221E4  7EA6              push.l  r6
  FFF221E6  054EC701          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF221EA  0528C801          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF221EE  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF221F4  6626              mov.l   #2, r6
  FFF221F6  F5564A            btst    #6, 4Ah[r5].b
  FFF221F9  201A              beq.b   loc_FFF22213  ; XREF OUT: 0xFFF22213:loc_FFF22213
  FFF221FB  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF22201  B145              movu.b  4[r4], r5
  FFF22203  64F5              and     #0Fh, r5
  FFF22205  6185              cmp     #8, r5
  FFF22207  210C              bne.b   loc_FFF22213  ; XREF OUT: 0xFFF22213:loc_FFF22213
  FFF22209  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2220F  F457              btst    #7, [r5].b
  FFF22211  2110              bne.b   loc_FFF22221  ; XREF OUT: 0xFFF22221:loc_FFF22221
loc_FFF22213:
  ; XREF IN: 0xFFF221F9(Code_Near_Jump), 0xFFF22207(Code_Near_Jump)
  FFF22213  391300            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF22216  6602              mov.l   #0, r2
  FFF22218  05388700          bsr.a   sub_FFF2A950  ; XREF OUT: 0xFFF2A950:sub_FFF2A950
  FFF2221C  6101              cmp     #0, r1
  FFF2221E  1B                bne.s   loc_FFF22221  ; XREF OUT: 0xFFF22221:loc_FFF22221
  FFF2221F  6636              mov.l   #3, r6
loc_FFF22221:
  ; XREF IN: 0xFFF22211(Code_Near_Jump), 0xFFF2221E(Code_Near_Jump)
  FFF22221  EF61              mov.l   r6, r1
  FFF22223  3F6601            rtsd    #4, r6-r6
