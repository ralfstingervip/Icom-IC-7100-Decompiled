; ============================================================================
; Function: sub_FFF22147
; Address:  0xFFF22147 - 0xFFF22189 (size=66 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF22189 (sub_FFF22189) [Code_Near_Call]
;   -> 0xFFF2A98E (sub_FFF2A98E) [Code_Near_Call]
; ============================================================================

sub_FFF22147:
  ; XREF IN: 0xFFF2212C(Data_Offset)
  FFF22147  7EA6              push.l  r6
  FFF22149  05EBC701          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2214D  05C5C801          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF22151  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF22157  6626              mov.l   #2, r6
  FFF22159  F5564A            btst    #6, 4Ah[r5].b
  FFF2215C  201A              beq.b   loc_FFF22176  ; XREF OUT: 0xFFF22176:loc_FFF22176
  FFF2215E  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF22164  B145              movu.b  4[r4], r5
  FFF22166  64F5              and     #0Fh, r5
  FFF22168  6185              cmp     #8, r5
  FFF2216A  210C              bne.b   loc_FFF22176  ; XREF OUT: 0xFFF22176:loc_FFF22176
  FFF2216C  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF22172  F457              btst    #7, [r5].b
  FFF22174  2110              bne.b   loc_FFF22184  ; XREF OUT: 0xFFF22184:loc_FFF22184
loc_FFF22176:
  ; XREF IN: 0xFFF2215C(Code_Near_Jump), 0xFFF2216A(Code_Near_Jump)
  FFF22176  391300            bsr.w   sub_FFF22189  ; XREF OUT: 0xFFF22189:sub_FFF22189
  FFF22179  6602              mov.l   #0, r2
  FFF2217B  05138800          bsr.a   sub_FFF2A98E  ; XREF OUT: 0xFFF2A98E:sub_FFF2A98E
  FFF2217F  6101              cmp     #0, r1
  FFF22181  1B                bne.s   loc_FFF22184  ; XREF OUT: 0xFFF22184:loc_FFF22184
  FFF22182  6636              mov.l   #3, r6
loc_FFF22184:
  ; XREF IN: 0xFFF22174(Code_Near_Jump), 0xFFF22181(Code_Near_Jump)
  FFF22184  EF61              mov.l   r6, r1
  FFF22186  3F6601            rtsd    #4, r6-r6
