; ============================================================================
; Function: sub_FFF1A3B6
; Address:  0xFFF1A3B6 - 0xFFF1A406 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1A4B9 (sub_FFF1A450) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1A4ED (sub_FFF1A4ED) [Code_Near_Call]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
;   -> 0xFFF1A328 (sub_FFF1A328) [Code_Near_Call]
; ============================================================================

sub_FFF1A3B6:
  ; XREF IN: 0xFFF1A4B9(Code_Near_Call)
  FFF1A3B6  FB42EFAA0000      mov.l   #byte_AAEF, r4  ; XREF OUT: 0x0000AAEF:byte_AAEF
  FFF1A3BC  5845              movu.b  [r4], r5
  FFF1A3BE  6105              cmp     #0, r5
  FFF1A3C0  2029              beq.b   loc_FFF1A3E9  ; XREF OUT: 0xFFF1A3E9:loc_FFF1A3E9
  FFF1A3C2  FB52E4DA0000      mov.l   #byte_DAE4, r5  ; XREF OUT: 0x0000DAE4:byte_DAE4
  FFF1A3C8  F456              btst    #6, [r5].b
  FFF1A3CA  FCDB52            scgeu.l r5
  FFF1A3CD  211C              bne.b   loc_FFF1A3E9  ; XREF OUT: 0xFFF1A3E9:loc_FFF1A3E9
  FFF1A3CF  391E01            bsr.w   sub_FFF1A4ED  ; XREF OUT: 0xFFF1A4ED:sub_FFF1A4ED
  FFF1A3D2  6141              cmp     #4, r1
  FFF1A3D4  2115              bne.b   loc_FFF1A3E9  ; XREF OUT: 0xFFF1A3E9:loc_FFF1A3E9
  FFF1A3D6  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A3DC  5A450402          movu.b  204h[r4], r5
  FFF1A3E0  6125              cmp     #2, r5
  FFF1A3E2  2807              bge.b   loc_FFF1A3E9  ; XREF OUT: 0xFFF1A3E9:loc_FFF1A3E9
  FFF1A3E4  6611              mov.l   #1, r1
  FFF1A3E6  39DB00            bsr.w   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
loc_FFF1A3E9:
  ; XREF IN: 0xFFF1A3C0(Code_Near_Jump), 0xFFF1A3CD(Code_Near_Jump), 0xFFF1A3D4(Code_Near_Jump), 0xFFF1A3E2(Code_Near_Jump)
  FFF1A3E9  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1A3EF  B2CD              movu.b  0Bh[r4], r5
  FFF1A3F1  755570            cmp     #70h, r5 ; 'p'
  FFF1A3F4  2911              blt.b   loc_FFF1A405  ; XREF OUT: 0xFFF1A405:loc_FFF1A405
  FFF1A3F6  3932FF            bsr.w   sub_FFF1A328  ; XREF OUT: 0xFFF1A328:sub_FFF1A328
  FFF1A3F9  6101              cmp     #0, r1
  FFF1A3FB  1A                bne.s   loc_FFF1A405  ; XREF OUT: 0xFFF1A405:loc_FFF1A405
  FFF1A3FC  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1A402  3C4B00            mov.b   #0, 0Bh[r4]
loc_FFF1A405:
  ; XREF IN: 0xFFF1A3F4(Code_Near_Jump), 0xFFF1A3FB(Code_Near_Jump)
  FFF1A405  02                rts
