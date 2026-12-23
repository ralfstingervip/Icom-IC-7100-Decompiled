; ============================================================================
; Function: sub_FFF0A07C
; Address:  0xFFF0A07C - 0xFFF0A0CE (size=82 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4341F (sub_FFF4341F) [Code_Near_Call]
; ============================================================================

sub_FFF0A07C:
  ; XREF IN: 0xFFF7DC64(Data_Offset)
  FFF0A07C  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A082  B0DC              movu.b  3[r5], r4
  FFF0A084  6621              mov.l   #2, r1
  FFF0A086  6114              cmp     #1, r4
  FFF0A088  2A45              bgt.b   loc_FFF0A0CD  ; XREF OUT: 0xFFF0A0CD:loc_FFF0A0CD
  FFF0A08A  FB52B6B50000      mov.l   #byte_B5B6, r5  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF0A090  F456              btst    #6, [r5].b
  FFF0A092  2138              bne.b   loc_FFF0A0CA  ; XREF OUT: 0xFFF0A0CA:loc_FFF0A0CA
  FFF0A094  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0A09A  F452              btst    #2, [r5].b
  FFF0A09C  210C              bne.b   loc_FFF0A0A8  ; XREF OUT: 0xFFF0A0A8:loc_FFF0A0A8
  FFF0A09E  FB523FAA0000      mov.l   #byte_AA3F, r5  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF0A0A4  F455              btst    #5, [r5].b
  FFF0A0A6  2124              bne.b   loc_FFF0A0CA  ; XREF OUT: 0xFFF0A0CA:loc_FFF0A0CA
loc_FFF0A0A8:
  ; XREF IN: 0xFFF0A09C(Code_Near_Jump)
  FFF0A0A8  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0A0AE  7C04              btst    #0, r4
  FFF0A0B0  FCE052            bmgeu   #0, [r5].b
  FFF0A0B3  F450              btst    #0, [r5].b
  FFF0A0B5  1F                bne.s   loc_FFF0A0BC  ; XREF OUT: 0xFFF0A0BC:loc_FFF0A0BC
  FFF0A0B6  05699303          bsr.a   sub_FFF4341F  ; XREF OUT: 0xFFF4341F:sub_FFF4341F
  FFF0A0BA  2E10              bra.b   loc_FFF0A0CA  ; XREF OUT: 0xFFF0A0CA:loc_FFF0A0CA
loc_FFF0A0BC:
  ; XREF IN: 0xFFF0A0B5(Code_Near_Jump)
  FFF0A0BC  FB32ECB10000      mov.l   #byte_B1EC, r3  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF0A0C2  FB42C4B50000      mov.l   #byte_B5C4, r4  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF0A0C8  D043              mov.w   [r4], [r3]
loc_FFF0A0CA:
  ; XREF IN: 0xFFF0A092(Code_Near_Jump), 0xFFF0A0A6(Code_Near_Jump), 0xFFF0A0BA(Code_Near_Jump)
  FFF0A0CA  6601              mov.l   #0, r1
  FFF0A0CC  02                rts
loc_FFF0A0CD:
  ; XREF IN: 0xFFF0A088(Code_Near_Jump)
  FFF0A0CD  02                rts
