; ============================================================================
; Function: sub_FFF3C790
; Address:  0xFFF3C790 - 0xFFF3C7D0 (size=64 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
; ============================================================================

sub_FFF3C790:
  ; XREF IN: 0xFFF86B9C(Data_Offset)
  FFF3C790  6E68              pushm   r6-r8
  FFF3C792  EF18              mov.l   r1, r8
  FFF3C794  05A02100          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3C798  6607              mov.l   #0, r7
  FFF3C79A  05782200          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3C79E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3C7A4  EF76              mov.l   r7, r6
  FFF3C7A6  F456              btst    #6, [r5].b
  FFF3C7A8  210F              bne.b   loc_FFF3C7B7  ; XREF OUT: 0xFFF3C7B7:loc_FFF3C7B7
  FFF3C7AA  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3C7B0  B14D              movu.b  5[r4], r5
  FFF3C7B2  FD74C506          tst     #6, r5
  FFF3C7B6  1B                bne.s   loc_FFF3C7B9  ; XREF OUT: 0xFFF3C7B9:loc_FFF3C7B9
loc_FFF3C7B7:
  ; XREF IN: 0xFFF3C7A8(Code_Near_Jump)
  FFF3C7B7  6616              mov.l   #1, r6
loc_FFF3C7B9:
  ; XREF IN: 0xFFF3C7B6(Code_Near_Jump)
  FFF3C7B9  EF61              mov.l   r6, r1
  FFF3C7BB  05D6E601          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF3C7BF  6101              cmp     #0, r1
  FFF3C7C1  1F                bne.s   loc_FFF3C7C8  ; XREF OUT: 0xFFF3C7C8:loc_FFF3C7C8
  FFF3C7C2  F88402            mov.b   #2, [r8]
  FFF3C7C5  6617              mov.l   #1, r7
  FFF3C7C7  0C                bra.s   loc_FFF3C7CB  ; XREF OUT: 0xFFF3C7CB:loc_FFF3C7CB
loc_FFF3C7C8:
  ; XREF IN: 0xFFF3C7C1(Code_Near_Jump)
  FFF3C7C8  F88401            mov.b   #1, [r8]
loc_FFF3C7CB:
  ; XREF IN: 0xFFF3C7C7(Code_Near_Jump)
  FFF3C7CB  EF71              mov.l   r7, r1
  FFF3C7CD  3F6803            rtsd    #0Ch, r6-r8
