; ============================================================================
; Function: sub_FFF429AC
; Address:  0xFFF429AC - 0xFFF42A00 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF416F2 (sub_FFF41339) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF425F8 (sub_FFF425F8) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF42A00 (sub_FFF42A00) [Code_Near_Call]
;   -> 0xFFF426A9 (sub_FFF426A9) [Code_Near_Call]
;   -> 0xFFF42629 (sub_FFF42629) [Code_Near_Call]
; ============================================================================

sub_FFF429AC:
  ; XREF IN: 0xFFF416F2(Code_Near_Call)
  FFF429AC  7EA6              push.l  r6
  FFF429AE  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF429B4  B54D              movu.b  15h[r4], r5
  FFF429B6  6105              cmp     #0, r5
  FFF429B8  2045              beq.b   loc_FFF429FD  ; XREF OUT: 0xFFF429FD:loc_FFF429FD
  FFF429BA  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF429C0  B0CD              movu.b  3[r4], r5
  FFF429C2  6105              cmp     #0, r5
  FFF429C4  2139              bne.b   loc_FFF429FD  ; XREF OUT: 0xFFF429FD:loc_FFF429FD
  FFF429C6  3909FC            bsr.w   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF429C9  6101              cmp     #0, r1
  FFF429CB  2132              bne.b   loc_FFF429FD  ; XREF OUT: 0xFFF429FD:loc_FFF429FD
  FFF429CD  392BFC            bsr.w   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF429D0  EF16              mov.l   r1, r6
  FFF429D2  6101              cmp     #0, r1
  FFF429D4  210E              bne.b   loc_FFF429E2  ; XREF OUT: 0xFFF429E2:loc_FFF429E2
  FFF429D6  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF429DC  5845              movu.b  [r4], r5
  FFF429DE  6105              cmp     #0, r5
  FFF429E0  201D              beq.b   loc_FFF429FD  ; XREF OUT: 0xFFF429FD:loc_FFF429FD
loc_FFF429E2:
  ; XREF IN: 0xFFF429D4(Code_Near_Jump)
  FFF429E2  05B5BCFC          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF429E6  6101              cmp     #0, r1
  FFF429E8  2115              bne.b   loc_FFF429FD  ; XREF OUT: 0xFFF429FD:loc_FFF429FD
  FFF429EA  391600            bsr.w   sub_FFF42A00  ; XREF OUT: 0xFFF42A00:sub_FFF42A00
  FFF429ED  6101              cmp     #0, r1
  FFF429EF  200E              beq.b   loc_FFF429FD  ; XREF OUT: 0xFFF429FD:loc_FFF429FD
  FFF429F1  6106              cmp     #0, r6
  FFF429F3  17                beq.s   loc_FFF429FA  ; XREF OUT: 0xFFF429FA:loc_FFF429FA
  FFF429F4  39B5FC            bsr.w   sub_FFF426A9  ; XREF OUT: 0xFFF426A9:sub_FFF426A9
  FFF429F7  3F6601            rtsd    #4, r6-r6
loc_FFF429FA:
  ; XREF IN: 0xFFF429F3(Code_Near_Jump)
  FFF429FA  392FFC            bsr.w   sub_FFF42629  ; XREF OUT: 0xFFF42629:sub_FFF42629
loc_FFF429FD:
  ; XREF IN: 0xFFF429B8(Code_Near_Jump), 0xFFF429C4(Code_Near_Jump), 0xFFF429CB(Code_Near_Jump), 0xFFF429E0(Code_Near_Jump), 0xFFF429E8(Code_Near_Jump), 0xFFF429EF(Code_Near_Jump)
  FFF429FD  3F6601            rtsd    #4, r6-r6
