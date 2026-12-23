; ============================================================================
; Function: sub_FFF5739C
; Address:  0xFFF5739C - 0xFFF573DD (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF57F8D (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF591C8 (sub_FFF59139) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF5720E (sub_FFF5720E) [Code_Near_Call]
; ============================================================================

sub_FFF5739C:
  ; XREF IN: 0xFFF57F8D(Code_Near_Call), 0xFFF591C8(Code_Near_Call)
  FFF5739C  6E69              pushm   r6-r9
  FFF5739E  FB5238430000      mov.l   #byte_4338, r5  ; XREF OUT: 0x00004338:byte_4338
  FFF573A4  5C58              movu.w  [r5], r8
  FFF573A6  5D5901            movu.w  2[r5], r9
  FFF573A9  3958FE            bsr.w   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF573AC  EF17              mov.l   r1, r7
  FFF573AE  EF16              mov.l   r1, r6
  FFF573B0  05A31800          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF573B4  4717              cmp     r1, r7
  FFF573B6  2824              bge.b   loc_FFF573DA  ; XREF OUT: 0xFFF573DA:loc_FFF573DA
  FFF573B8  4778              cmp     r7, r8
  FFF573BA  1D                bne.s   loc_FFF573BF  ; XREF OUT: 0xFFF573BF:loc_FFF573BF
  FFF573BB  EF96              mov.l   r9, r6
  FFF573BD  2E18              bra.b   loc_FFF573D5  ; XREF OUT: 0xFFF573D5:loc_FFF573D5
loc_FFF573BF:
  ; XREF IN: 0xFFF573BA(Code_Near_Jump)
  FFF573BF  4787              cmp     r8, r7
  FFF573C1  280A              bge.b   loc_FFF573CB  ; XREF OUT: 0xFFF573CB:loc_FFF573CB
  FFF573C3  4779              cmp     r7, r9
  FFF573C5  2A06              bgt.b   loc_FFF573CB  ; XREF OUT: 0xFFF573CB:loc_FFF573CB
  FFF573C7  6216              add     #1, r6
  FFF573C9  2E0C              bra.b   loc_FFF573D5  ; XREF OUT: 0xFFF573D5:loc_FFF573D5
loc_FFF573CB:
  ; XREF IN: 0xFFF573C1(Code_Near_Jump), 0xFFF573C5(Code_Near_Jump)
  FFF573CB  4778              cmp     r7, r8
  FFF573CD  2808              bge.b   loc_FFF573D5  ; XREF OUT: 0xFFF573D5:loc_FFF573D5
  FFF573CF  4797              cmp     r9, r7
  FFF573D1  2A04              bgt.b   loc_FFF573D5  ; XREF OUT: 0xFFF573D5:loc_FFF573D5
  FFF573D3  6016              sub     #1, r6
loc_FFF573D5:
  ; XREF IN: 0xFFF573BD(Code_Near_Jump), 0xFFF573C9(Code_Near_Jump), 0xFFF573CD(Code_Near_Jump), 0xFFF573D1(Code_Near_Jump)
  FFF573D5  5F61              movu.w  r6, r1
  FFF573D7  3937FE            bsr.w   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
loc_FFF573DA:
  ; XREF IN: 0xFFF573B6(Code_Near_Jump)
  FFF573DA  3F6904            rtsd    #10h, r6-r9
