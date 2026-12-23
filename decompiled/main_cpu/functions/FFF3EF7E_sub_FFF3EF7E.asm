; ============================================================================
; Function: sub_FFF3EF7E
; Address:  0xFFF3EF7E - 0xFFF3EFC1 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBC2 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF4CB17 (sub_FFF4CB17) [Code_Near_Call]
;   -> 0xFFF4CAF6 (sub_FFF4CAF6) [Code_Near_Call]
;   -> 0xFFF367E2 (sub_FFF367E2) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF56FD5 (sub_FFF56FD5) [Code_Near_Jump]
; ============================================================================

sub_FFF3EF7E:
  ; XREF IN: 0xFFF1BBC2(Code_Near_Call)
  FFF3EF7E  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3EF84  5A45B105          movu.b  5B1h[r4], r5
  FFF3EF88  6105              cmp     #0, r5
  FFF3EF8A  19                bne.s   loc_FFF3EF93  ; XREF OUT: 0xFFF3EF93:loc_FFF3EF93
  FFF3EF8B  053D7EFF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF3EF8F  6121              cmp     #2, r1
  FFF3EF91  212F              bne.b   loc_FFF3EFC0  ; XREF OUT: 0xFFF3EFC0:loc_FFF3EFC0
loc_FFF3EF93:
  ; XREF IN: 0xFFF3EF8A(Code_Near_Jump)
  FFF3EF93  0584DB00          bsr.a   sub_FFF4CB17  ; XREF OUT: 0xFFF4CB17:sub_FFF4CB17
  FFF3EF97  6101              cmp     #0, r1
  FFF3EF99  2112              bne.b   loc_FFF3EFAB  ; XREF OUT: 0xFFF3EFAB:loc_FFF3EFAB
  FFF3EF9B  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF3EFA1  5845              movu.b  [r4], r5
  FFF3EFA3  6105              cmp     #0, r5
  FFF3EFA5  16                beq.s   loc_FFF3EFAB  ; XREF OUT: 0xFFF3EFAB:loc_FFF3EFAB
  FFF3EFA6  0550DB00          bsr.a   sub_FFF4CAF6  ; XREF OUT: 0xFFF4CAF6:sub_FFF4CAF6
  FFF3EFAA  0B                bra.s   loc_FFF3EFAD  ; XREF OUT: 0xFFF3EFAD:loc_FFF3EFAD
loc_FFF3EFAB:
  ; XREF IN: 0xFFF3EF99(Code_Near_Jump), 0xFFF3EFA5(Code_Near_Jump)
  FFF3EFAB  6611              mov.l   #1, r1
loc_FFF3EFAD:
  ; XREF IN: 0xFFF3EFAA(Code_Near_Jump)
  FFF3EFAD  6101              cmp     #0, r1
  FFF3EFAF  2011              beq.b   loc_FFF3EFC0  ; XREF OUT: 0xFFF3EFC0:loc_FFF3EFC0
  FFF3EFB1  053178FF          bsr.a   sub_FFF367E2  ; XREF OUT: 0xFFF367E2:sub_FFF367E2
  FFF3EFB5  6601              mov.l   #0, r1
  FFF3EFB7  394400            bsr.w   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF3EFBA  6601              mov.l   #0, r1
  FFF3EFBC  04198001          bra.a   sub_FFF56FD5  ; XREF OUT: 0xFFF56FD5:sub_FFF56FD5
loc_FFF3EFC0:
  ; XREF IN: 0xFFF3EF91(Code_Near_Jump), 0xFFF3EFAF(Code_Near_Jump)
  FFF3EFC0  02                rts
