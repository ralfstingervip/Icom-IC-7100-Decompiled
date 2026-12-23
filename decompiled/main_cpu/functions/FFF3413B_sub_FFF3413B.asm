; ============================================================================
; Function: sub_FFF3413B
; Address:  0xFFF3413B - 0xFFF34181 (size=70 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
; ============================================================================

sub_FFF3413B:
  ; XREF IN: 0xFFF7FAF0(Data_Offset)
  FFF3413B  6E67              pushm   r6-r7
  FFF3413D  EF17              mov.l   r1, r7
  FFF3413F  05F5A700          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF34143  05CFA800          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF34147  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3414D  6616              mov.l   #1, r6
  FFF3414F  F5564A            btst    #6, 4Ah[r5].b
  FFF34152  201A              beq.b   loc_FFF3416C  ; XREF OUT: 0xFFF3416C:loc_FFF3416C
  FFF34154  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3415A  B145              movu.b  4[r4], r5
  FFF3415C  64F5              and     #0Fh, r5
  FFF3415E  6185              cmp     #8, r5
  FFF34160  210C              bne.b   loc_FFF3416C  ; XREF OUT: 0xFFF3416C:loc_FFF3416C
  FFF34162  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF34168  F457              btst    #7, [r5].b
  FFF3416A  210F              bne.b   loc_FFF34179  ; XREF OUT: 0xFFF34179:loc_FFF34179
loc_FFF3416C:
  ; XREF IN: 0xFFF34152(Code_Near_Jump), 0xFFF34160(Code_Near_Jump)
  FFF3416C  055C2C00          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF34170  6101              cmp     #0, r1
  FFF34172  1F                bne.s   loc_FFF34179  ; XREF OUT: 0xFFF34179:loc_FFF34179
  FFF34173  6606              mov.l   #0, r6
  FFF34175  F87401            mov.b   #1, [r7]
  FFF34178  0C                bra.s   loc_FFF3417C  ; XREF OUT: 0xFFF3417C:loc_FFF3417C
loc_FFF34179:
  ; XREF IN: 0xFFF3416A(Code_Near_Jump), 0xFFF34172(Code_Near_Jump)
  FFF34179  F87402            mov.b   #2, [r7]
loc_FFF3417C:
  ; XREF IN: 0xFFF34178(Code_Near_Jump)
  FFF3417C  EF61              mov.l   r6, r1
  FFF3417E  3F6702            rtsd    #8, r6-r7
