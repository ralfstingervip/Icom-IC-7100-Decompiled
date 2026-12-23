; ============================================================================
; Function: sub_FFF59E54
; Address:  0xFFF59E54 - 0xFFF59E9F (size=75 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF30177 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF303F3 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF65C6E (sub_FFF65B7E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CDD4: '            '
; ============================================================================

sub_FFF59E54:
  ; XREF IN: 0xFFF30177(Code_Near_Call), 0xFFF303F3(Code_Near_Call), 0xFFF65C6E(Code_Near_Call)
  FFF59E54  6E68              pushm   r6-r8
  FFF59E56  FB82D4CDF9FF      mov.l   #asc_FFF9CDD4, r8; "            "  ; XREF OUT: 0xFFF9CDD4:asc_FFF9CDD4
  FFF59E5C  EF82              mov.l   r8, r2
  FFF59E5E  66C3              mov.l   #0Ch, r3
  FFF59E60  EF16              mov.l   r1, r6
  FFF59E62  05991702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59E66  6607              mov.l   #0, r7
  FFF59E68  6101              cmp     #0, r1
  FFF59E6A  2130              bne.b   loc_FFF59E9A  ; XREF OUT: 0xFFF59E9A:loc_FFF59E9A
  FFF59E6C  EF82              mov.l   r8, r2
  FFF59E6E  71610C            add     #0Ch, r6, r1
  FFF59E71  6683              mov.l   #8, r3
  FFF59E73  05881702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59E77  6101              cmp     #0, r1
  FFF59E79  2121              bne.b   loc_FFF59E9A  ; XREF OUT: 0xFFF59E9A:loc_FFF59E9A
  FFF59E7B  EF82              mov.l   r8, r2
  FFF59E7D  716114            add     #14h, r6, r1
  FFF59E80  6683              mov.l   #8, r3
  FFF59E82  05791702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59E86  6101              cmp     #0, r1
  FFF59E88  2112              bne.b   loc_FFF59E9A  ; XREF OUT: 0xFFF59E9A:loc_FFF59E9A
  FFF59E8A  EF82              mov.l   r8, r2
  FFF59E8C  71611C            add     #1Ch, r6, r1
  FFF59E8F  6683              mov.l   #8, r3
  FFF59E91  056A1702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59E95  6101              cmp     #0, r1
  FFF59E97  1B                bne.s   loc_FFF59E9A  ; XREF OUT: 0xFFF59E9A:loc_FFF59E9A
  FFF59E98  6617              mov.l   #1, r7
loc_FFF59E9A:
  ; XREF IN: 0xFFF59E6A(Code_Near_Jump), 0xFFF59E79(Code_Near_Jump), 0xFFF59E88(Code_Near_Jump), 0xFFF59E97(Code_Near_Jump)
  FFF59E9A  EF71              mov.l   r7, r1
  FFF59E9C  3F6803            rtsd    #0Ch, r6-r8
