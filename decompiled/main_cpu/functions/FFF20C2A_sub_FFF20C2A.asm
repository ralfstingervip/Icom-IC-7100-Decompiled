; ============================================================================
; Function: sub_FFF20C2A
; Address:  0xFFF20C2A - 0xFFF20C84 (size=90 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF205B6 (sub_FFF205B6) [Code_Near_Call]
;   -> 0xFFF3EED3 (sub_FFF3EED3) [Code_Near_Call]
;   -> 0xFFF24F9B (sub_FFF24F9B) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF20C2A:
  ; XREF IN: 0xFFF20C0C(Data_Offset)
  FFF20C2A  050ADD01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF20C2E  05E4DD01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF20C32  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20C38  59F104            movu.b  4[r15], r1
  FFF20C3B  EF15              mov.l   r1, r5
  FFF20C3D  64F5              and     #0Fh, r5
  FFF20C3F  6195              cmp     #9, r5
  FFF20C41  2040              beq.b   loc_FFF20C81  ; XREF OUT: 0xFFF20C81:loc_FFF20C81
  FFF20C43  6841              shlr    #4, r1
  FFF20C45  6614              mov.l   #1, r4
  FFF20C47  6623              mov.l   #2, r3
  FFF20C49  6602              mov.l   #0, r2
  FFF20C4B  5B11              movu.b  r1, r1
  FFF20C4D  0511A0FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF20C51  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20C57  59F504            movu.b  4[r15], r5
  FFF20C5A  64F1              and     #0Fh, r1
  FFF20C5C  64F5              and     #0Fh, r5
  FFF20C5E  6C41              shll    #4, r1
  FFF20C60  5715              or      r1, r5
  FFF20C62  C7F504            mov.b   r5, 4[r15]
  FFF20C65  3951F9            bsr.w   sub_FFF205B6  ; XREF OUT: 0xFFF205B6:sub_FFF205B6
  FFF20C68  056BE201          bsr.a   sub_FFF3EED3  ; XREF OUT: 0xFFF3EED3:sub_FFF3EED3
  FFF20C6C  6621              mov.l   #2, r1
  FFF20C6E  052D4300          bsr.a   sub_FFF24F9B  ; XREF OUT: 0xFFF24F9B:sub_FFF24F9B
  FFF20C72  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20C78  B94D              movu.w  0Ah[r4], r5
  FFF20C7A  6145              cmp     #4, r5
  FFF20C7C  1D                bne.s   loc_FFF20C81  ; XREF OUT: 0xFFF20C81:loc_FFF20C81
  FFF20C7D  05BE0DFF          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF20C81:
  ; XREF IN: 0xFFF20C41(Code_Near_Jump), 0xFFF20C7C(Code_Near_Jump)
  FFF20C81  6601              mov.l   #0, r1
  FFF20C83  02                rts
