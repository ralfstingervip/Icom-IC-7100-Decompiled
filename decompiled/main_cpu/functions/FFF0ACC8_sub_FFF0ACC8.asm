; ============================================================================
; Function: sub_FFF0ACC8
; Address:  0xFFF0ACC8 - 0xFFF0AD23 (size=91 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Jump]
; ============================================================================

sub_FFF0ACC8:
  ; XREF IN: 0xFFF7D518(Data_Offset)
  FFF0ACC8  6E67              pushm   r6-r7
  FFF0ACCA  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0ACD0  EF17              mov.l   r1, r7
  FFF0ACD2  F457              btst    #7, [r5].b
  FFF0ACD4  201C              beq.b   loc_FFF0ACF0  ; XREF OUT: 0xFFF0ACF0:loc_FFF0ACF0
  FFF0ACD6  FB121FAF0000      mov.l   #byte_AF1F, r1  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF0ACDC  05E9EC01          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF0ACE0  FB4220AF0000      mov.l   #byte_AF20, r4  ; XREF OUT: 0x0000AF20:byte_AF20
  FFF0ACE6  EC45              mov.l   [r4], r5
  FFF0ACE8  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF0ACEE  E345              mov.l   r5, [r4]
loc_FFF0ACF0:
  ; XREF IN: 0xFFF0ACD4(Code_Near_Jump)
  FFF0ACF0  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF0ACF6  EC41              mov.l   [r4], r1
  FFF0ACF8  FB626C060000      mov.l   #byte_66C, r6  ; XREF OUT: 0x0000066C:byte_66C
  FFF0ACFE  05423800          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF0AD02  7A71              bclr    #7, r1
  FFF0AD04  5B15              movu.b  r1, r5
  FFF0AD06  6C15              shll    #1, r5
  FFF0AD08  6C25              shll    #2, r5
  FFF0AD0A  4B56              add     r5, r6
  FFF0AD0C  EC62              mov.l   [r6], r2
  FFF0AD0E  6613              mov.l   #1, r3
  FFF0AD10  EF71              mov.l   r7, r1
  FFF0AD12  399DFC            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0AD15  F8142D            mov.b   #2Dh, [r1] ; '-'
  FFF0AD18  A86A              mov.l   4[r6], r2
  FFF0AD1A  6211              add     #1, r1
  FFF0AD1C  6613              mov.l   #1, r3
  FFF0AD1E  6F67              popm    r6-r7
  FFF0AD20  388FFC            bra.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
