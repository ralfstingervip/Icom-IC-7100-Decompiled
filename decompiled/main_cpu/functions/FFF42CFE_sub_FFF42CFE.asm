; ============================================================================
; Function: sub_FFF42CFE
; Address:  0xFFF42CFE - 0xFFF42D66 (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42CE8 (sub_FFF42CEB) [Code_Near_Call]
; ============================================================================

sub_FFF42CFE:
  ; XREF IN: 0xFFF42CE8(Code_Near_Call)
  FFF42CFE  5B11              movu.b  r1, r1
  FFF42D00  7551F0            cmp     #-10h, r1
  FFF42D03  2819              bge.b   loc_FFF42D1C  ; XREF OUT: 0xFFF42D1C:loc_FFF42D1C
  FFF42D05  7551B0            cmp     #-50h, r1
  FFF42D08  2914              blt.b   loc_FFF42D1C  ; XREF OUT: 0xFFF42D1C:loc_FFF42D1C
  FFF42D0A  FB5217890000      mov.l   #byte_8917, r5  ; XREF OUT: 0x00008917:byte_8917
  FFF42D10  FBF216890000      mov.l   #byte_8916, r15  ; XREF OUT: 0x00008916:byte_8916
  FFF42D16  C351              mov.b   r1, [r5]
  FFF42D18  F8F401            mov.b   #1, [r15]
  FFF42D1B  02                rts
loc_FFF42D1C:
  ; XREF IN: 0xFFF42D03(Code_Near_Jump), 0xFFF42D08(Code_Near_Jump)
  FFF42D1C  FBF216890000      mov.l   #byte_8916, r15  ; XREF OUT: 0x00008916:byte_8916
  FFF42D22  58F4              movu.b  [r15], r4
  FFF42D24  6104              cmp     #0, r4
  FFF42D26  203F              beq.b   loc_FFF42D65  ; XREF OUT: 0xFFF42D65:loc_FFF42D65
  FFF42D28  FB2217890000      mov.l   #byte_8917, r2  ; XREF OUT: 0x00008917:byte_8917
  FFF42D2E  FE0421            mov.b   r1, [r4, r2]
  FFF42D31  7621F000          and     #0F0h, r1
  FFF42D35  7551A0            cmp     #-60h, r1
  FFF42D38  2127              bne.b   loc_FFF42D5F  ; XREF OUT: 0xFFF42D5F:loc_FFF42D5F
  FFF42D3A  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42D40  F052              bset    #2, [r5].b
  FFF42D42  FB5215890000      mov.l   #byte_8915, r5  ; XREF OUT: 0x00008915:byte_8915
  FFF42D48  C354              mov.b   r4, [r5]
  FFF42D4A  FB1227890000      mov.l   #byte_8927, r1  ; XREF OUT: 0x00008927:byte_8927
  FFF42D50  714301            add     #1, r4, r3
  FFF42D53  7F8F              smovf
  FFF42D55  FBF216890000      mov.l   #byte_8916, r15  ; XREF OUT: 0x00008916:byte_8916
  FFF42D5B  F8F400            mov.b   #0, [r15]
  FFF42D5E  02                rts
loc_FFF42D5F:
  ; XREF IN: 0xFFF42D38(Code_Near_Jump)
  FFF42D5F  6214              add     #1, r4
  FFF42D61  64F4              and     #0Fh, r4
  FFF42D63  C3F4              mov.b   r4, [r15]
loc_FFF42D65:
  ; XREF IN: 0xFFF42D26(Code_Near_Jump)
  FFF42D65  02                rts
