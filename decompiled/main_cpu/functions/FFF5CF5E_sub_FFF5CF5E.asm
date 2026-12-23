; ============================================================================
; Function: sub_FFF5CF5E
; Address:  0xFFF5CF5E - 0xFFF5CFC9 (size=107 bytes, chunks=1)
; Callers (53):
;   <- 0xFFF5D104 (sub_FFF5D0F8) [Code_Near_Call]
;   <- 0xFFF5D113 (sub_FFF5D0F8) [Code_Near_Call]
;   <- 0xFFF5D133 (sub_FFF5D118) [Code_Near_Call]
;   <- 0xFFF5D144 (sub_FFF5D118) [Code_Near_Call]
;   <- 0xFFF5D165 (sub_FFF5D14A) [Code_Near_Call]
;   <- 0xFFF5D176 (sub_FFF5D14A) [Code_Near_Call]
;   <- 0xFFF5D5E4 (sub_FFF5D5D6) [Code_Near_Call]
;   <- 0xFFF5D606 (sub_FFF5D5D6) [Code_Near_Call]
;   <- 0xFFF5D889 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5D8B6 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DAC2 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DB63 (sub_FFF5DB4D) [Code_Near_Jump]
;   <- 0xFFF5DFD6 (sub_FFF5DFAA) [Code_Near_Call]
;   <- 0xFFF5DFE9 (sub_FFF5DFAA) [Code_Near_Jump]
;   <- 0xFFF5E01E (sub_FFF5E008) [Code_Near_Jump]
;   <- 0xFFF5E043 (sub_FFF5E035) [Code_Near_Call]
;   <- 0xFFF5E061 (sub_FFF5E035) [Code_Near_Jump]
;   <- 0xFFF5E2C6 (sub_FFF5E2BC) [Code_Near_Jump]
;   <- 0xFFF5E794 (sub_FFF5E772) [Code_Near_Call]
;   <- 0xFFF5E994 (sub_FFF5E95A) [Code_Near_Call]
;   <- 0xFFF5E9A5 (sub_FFF5E95A) [Code_Near_Call]
;   <- 0xFFF5ED5F (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5ED6A (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5EEAD (sub_FFF5EE5C) [Code_Near_Call]
;   <- 0xFFF5EEF5 (sub_FFF5EED2) [Code_Near_Call]
;   <- 0xFFF5EFC2 (sub_FFF5EF90) [Code_Near_Call]
;   <- 0xFFF5EFE8 (sub_FFF5EF90) [Code_Near_Call]
;   <- 0xFFF5F06F (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F0C9 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F0D7 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F148 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F1A3 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F1B1 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF5F217 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F296 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F2C3 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F2D1 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F3CD (sub_FFF5F3B9) [Code_Near_Call]
;   <- 0xFFF5F3DE (sub_FFF5F3B9) [Code_Near_Call]
;   <- 0xFFF5F53E (sub_FFF5F525) [Code_Near_Call]
;   <- 0xFFF5F58B (sub_FFF5F562) [Code_Near_Jump]
;   <- 0xFFF5F5C5 (sub_FFF5F58E) [Code_Near_Jump]
;   <- 0xFFF5F5EE (sub_FFF5F5C8) [Code_Near_Jump]
;   <- 0xFFF5F617 (sub_FFF5F5F1) [Code_Near_Jump]
;   <- 0xFFF5F62A (sub_FFF5F61A) [Code_Near_Jump]
;   <- 0xFFF5F653 (sub_FFF5F62D) [Code_Near_Jump]
;   <- 0xFFF5F676 (sub_FFF5F656) [Code_Near_Jump]
;   <- 0xFFF6374D (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF63858 (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF653A2 (sub_FFF652BD) [Code_Near_Call]
;   ... (3 more callers)
; Callees (4):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5FAC8 (sub_FFF5FAC8) [Code_Near_Call]
;   -> 0xFFF5CE63 (sub_FFF5CE63) [Code_Near_Jump]
; ============================================================================

sub_FFF5CF5E:
  ; XREF IN: 0xFFF5D104(Code_Near_Call), 0xFFF5D113(Code_Near_Call), 0xFFF5D133(Code_Near_Call), 0xFFF5D144(Code_Near_Call), 0xFFF5D165(Code_Near_Call), 0xFFF5D176(Code_Near_Call), 0xFFF5D5E4(Code_Near_Call), 0xFFF5D606(Code_Near_Call), ... (+45)
  FFF5CF5E  6E68              pushm   r6-r8
  FFF5CF60  EF17              mov.l   r1, r7
  FFF5CF62  EF28              mov.l   r2, r8
  FFF5CF64  05938DFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5CF68  FB3206160100      mov.l   #byte_11606, r3  ; XREF OUT: 0x00011606:byte_11606
  FFF5CF6E  5835              movu.b  [r3], r5
  FFF5CF70  FB4207160100      mov.l   #byte_11607, r4  ; XREF OUT: 0x00011607:byte_11607
  FFF5CF76  6215              add     #1, r5
  FFF5CF78  C335              mov.b   r5, [r3]
  FFF5CF7A  F84401            mov.b   #1, [r4]
  FFF5CF7D  05978DFD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5CF81  6107              cmp     #0, r7
  FFF5CF83  2A06              bgt.b   loc_FFF5CF89  ; XREF OUT: 0xFFF5CF89:loc_FFF5CF89
  FFF5CF85  6626              mov.l   #2, r6
  FFF5CF87  2E25              bra.b   loc_FFF5CFAC  ; XREF OUT: 0xFFF5CFAC:loc_FFF5CFAC
loc_FFF5CF89:
  ; XREF IN: 0xFFF5CF83(Code_Near_Jump), 0xFFF5CFAA(Code_Near_Jump)
  FFF5CF89  6612              mov.l   #1, r2
  FFF5CF8B  EF71              mov.l   r7, r1
  FFF5CF8D  393B2B            bsr.w   sub_FFF5FAC8  ; XREF OUT: 0xFFF5FAC8:sub_FFF5FAC8
  FFF5CF90  711600            add     #0, r1, r6
  FFF5CF93  2019              beq.b   loc_FFF5CFAC  ; XREF OUT: 0xFFF5CFAC:loc_FFF5CFAC
  FFF5CF95  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5CF9B  CC45              mov.b   [r4], r5
  FFF5CF9D  755511            cmp     #11h, r5
  FFF5CFA0  18                bne.s   loc_FFF5CFA8  ; XREF OUT: 0xFFF5CFA8:loc_FFF5CFA8
  FFF5CFA1  6106              cmp     #0, r6
  FFF5CFA3  2B05              ble.b   loc_FFF5CFA8  ; XREF OUT: 0xFFF5CFA8:loc_FFF5CFA8
  FFF5CFA5  6606              mov.l   #0, r6
  FFF5CFA7  0D                bra.s   loc_FFF5CFAC  ; XREF OUT: 0xFFF5CFAC:loc_FFF5CFAC
loc_FFF5CFA8:
  ; XREF IN: 0xFFF5CFA0(Code_Near_Jump), 0xFFF5CFA3(Code_Near_Jump)
  FFF5CFA8  6106              cmp     #0, r6
  FFF5CFAA  28DF              bge.b   loc_FFF5CF89  ; XREF OUT: 0xFFF5CF89:loc_FFF5CF89
loc_FFF5CFAC:
  ; XREF IN: 0xFFF5CF87(Code_Near_Jump), 0xFFF5CF93(Code_Near_Jump), 0xFFF5CFA7(Code_Near_Jump)
  FFF5CFAC  054B8DFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5CFB0  FB3206160100      mov.l   #byte_11606, r3  ; XREF OUT: 0x00011606:byte_11606
  FFF5CFB6  5835              movu.b  [r3], r5
  FFF5CFB8  6015              sub     #1, r5
  FFF5CFBA  C335              mov.b   r5, [r3]
  FFF5CFBC  05588DFD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5CFC0  5B82              movu.b  r8, r2
  FFF5CFC2  EF61              mov.l   r6, r1
  FFF5CFC4  6F68              popm    r6-r8
  FFF5CFC6  389DFE            bra.w   sub_FFF5CE63  ; XREF OUT: 0xFFF5CE63:sub_FFF5CE63
