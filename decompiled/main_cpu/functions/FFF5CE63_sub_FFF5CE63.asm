; ============================================================================
; Function: sub_FFF5CE63
; Address:  0xFFF5CE63 - 0xFFF5CF0D (size=170 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5CFC6 (sub_FFF5CF5E) [Code_Near_Jump]
;   <- 0xFFF5D479 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D5D0 (sub_FFF5D47F) [Code_Near_Call]
;   <- 0xFFF5D83A (sub_FFF5D742) [Code_Near_Call]
;   <- 0xFFF6286C (sub_FFF62817) [Code_Near_Jump]
;   <- 0xFFF6E448 (sub_FFF6E406) [Code_Near_Jump]
; ============================================================================

sub_FFF5CE63:
  ; XREF IN: 0xFFF5CFC6(Code_Near_Jump), 0xFFF5D479(Code_Near_Call), 0xFFF5D5D0(Code_Near_Call), 0xFFF5D83A(Code_Near_Call), 0xFFF6286C(Code_Near_Jump), 0xFFF6E448(Code_Near_Jump)
  FFF5CE63  6101              cmp     #0, r1
  FFF5CE65  1E                bne.s   loc_FFF5CE6B  ; XREF OUT: 0xFFF5CE6B:loc_FFF5CE6B
  FFF5CE66  6601              mov.l   #0, r1
  FFF5CE68  38A400            bra.w   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CE6B:
  ; XREF IN: 0xFFF5CE65(Code_Near_Jump)
  FFF5CE6B  7601F3B9          cmp     #-460Dh, r1
  FFF5CE6F  211C              bne.b   loc_FFF5CE8B  ; XREF OUT: 0xFFF5CE8B:loc_FFF5CE8B
  FFF5CE71  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF5CE77  EC45              mov.l   [r4], r5
  FFF5CE79  6105              cmp     #0, r5
  FFF5CE7B  2B08              ble.b   loc_FFF5CE83  ; XREF OUT: 0xFFF5CE83:loc_FFF5CE83
  FFF5CE7D  FB16FB            mov.l   #-5, r1
  FFF5CE80  388C00            bra.w   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CE83:
  ; XREF IN: 0xFFF5CE7B(Code_Near_Jump)
  FFF5CE83  EC45              mov.l   [r4], r5
  FFF5CE85  6105              cmp     #0, r5
  FFF5CE87  2970              blt.b   loc_FFF5CEF7  ; XREF OUT: 0xFFF5CEF7:loc_FFF5CEF7
  FFF5CE89  2E73              bra.b   loc_FFF5CEFC  ; XREF OUT: 0xFFF5CEFC:loc_FFF5CEFC
loc_FFF5CE8B:
  ; XREF IN: 0xFFF5CE6F(Code_Near_Jump)
  FFF5CE8B  7601F6B9          cmp     #-460Ah, r1
  FFF5CE8F  1E                bne.s   loc_FFF5CE95  ; XREF OUT: 0xFFF5CE95:loc_FFF5CE95
  FFF5CE90  FB16FA            mov.l   #-6, r1
  FFF5CE93  2E79              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CE95:
  ; XREF IN: 0xFFF5CE8F(Code_Near_Jump)
  FFF5CE95  7601F9B9          cmp     #-4607h, r1
  FFF5CE99  1E                bne.s   loc_FFF5CE9F  ; XREF OUT: 0xFFF5CE9F:loc_FFF5CE9F
  FFF5CE9A  FB16F8            mov.l   #-8, r1
  FFF5CE9D  2E6F              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CE9F:
  ; XREF IN: 0xFFF5CE99(Code_Near_Jump)
  FFF5CE9F  7601F7B9          cmp     #-4609h, r1
  FFF5CEA3  2111              bne.b   loc_FFF5CEB4  ; XREF OUT: 0xFFF5CEB4:loc_FFF5CEB4
  FFF5CEA5  5B22              movu.b  r2, r2
  FFF5CEA7  FB16F4            mov.l   #-0Ch, r1
  FFF5CEAA  755246            cmp     #46h, r2 ; 'F'
  FFF5CEAD  215F              bne.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
  FFF5CEAF  FB16F5            mov.l   #-0Bh, r1
  FFF5CEB2  2E5A              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CEB4:
  ; XREF IN: 0xFFF5CEA3(Code_Near_Jump)
  FFF5CEB4  7601F5B9          cmp     #-460Bh, r1
  FFF5CEB8  2030              beq.b   loc_FFF5CEE8  ; XREF OUT: 0xFFF5CEE8:loc_FFF5CEE8
  FFF5CEBA  6121              cmp     #2, r1
  FFF5CEBC  202C              beq.b   loc_FFF5CEE8  ; XREF OUT: 0xFFF5CEE8:loc_FFF5CEE8
  FFF5CEBE  6111              cmp     #1, r1
  FFF5CEC0  2028              beq.b   loc_FFF5CEE8  ; XREF OUT: 0xFFF5CEE8:loc_FFF5CEE8
  FFF5CEC2  7601EFB9          cmp     #-4611h, r1
  FFF5CEC6  2027              beq.b   loc_FFF5CEED  ; XREF OUT: 0xFFF5CEED:loc_FFF5CEED
  FFF5CEC8  7601E9B9          cmp     #-4617h, r1
  FFF5CECC  2026              beq.b   loc_FFF5CEF2  ; XREF OUT: 0xFFF5CEF2:loc_FFF5CEF2
  FFF5CECE  7601FDB9          cmp     #-4603h, r1
  FFF5CED2  2025              beq.b   loc_FFF5CEF7  ; XREF OUT: 0xFFF5CEF7:loc_FFF5CEF7
  FFF5CED4  7601FAB9          cmp     #-4606h, r1
  FFF5CED8  2024              beq.b   loc_FFF5CEFC  ; XREF OUT: 0xFFF5CEFC:loc_FFF5CEFC
  FFF5CEDA  76017DB9          cmp     #-4683h, r1
  FFF5CEDE  2023              beq.b   loc_FFF5CF01  ; XREF OUT: 0xFFF5CF01:loc_FFF5CF01
  FFF5CEE0  76017EB9          cmp     #-4682h, r1
  FFF5CEE4  2021              beq.b   loc_FFF5CF05  ; XREF OUT: 0xFFF5CF05:loc_FFF5CF05
  FFF5CEE6  2E23              bra.b   loc_FFF5CF09  ; XREF OUT: 0xFFF5CF09:loc_FFF5CF09
loc_FFF5CEE8:
  ; XREF IN: 0xFFF5CEB8(Code_Near_Jump), 0xFFF5CEBC(Code_Near_Jump), 0xFFF5CEC0(Code_Near_Jump)
  FFF5CEE8  FB16FC            mov.l   #-4, r1
  FFF5CEEB  2E21              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CEED:
  ; XREF IN: 0xFFF5CEC6(Code_Near_Jump)
  FFF5CEED  FB16F9            mov.l   #-7, r1
  FFF5CEF0  2E1C              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CEF2:
  ; XREF IN: 0xFFF5CECC(Code_Near_Jump)
  FFF5CEF2  FB16F1            mov.l   #-0Fh, r1
  FFF5CEF5  2E17              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CEF7:
  ; XREF IN: 0xFFF5CE87(Code_Near_Jump), 0xFFF5CED2(Code_Near_Jump)
  FFF5CEF7  FB16FE            mov.l   #-2, r1
  FFF5CEFA  2E12              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CEFC:
  ; XREF IN: 0xFFF5CE89(Code_Near_Jump), 0xFFF5CED8(Code_Near_Jump)
  FFF5CEFC  FB16FF            mov.l   #-1, r1
  FFF5CEFF  2E0D              bra.b   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CF01:
  ; XREF IN: 0xFFF5CEDE(Code_Near_Jump)
  FFF5CF01  FB16EC            mov.l   #-14h, r1
  FFF5CF04  08                bra.s   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CF05:
  ; XREF IN: 0xFFF5CEE4(Code_Near_Jump)
  FFF5CF05  FB16EB            mov.l   #-15h, r1
  FFF5CF08  0C                bra.s   loc_FFF5CF0C  ; XREF OUT: 0xFFF5CF0C:loc_FFF5CF0C
loc_FFF5CF09:
  ; XREF IN: 0xFFF5CEE6(Code_Near_Jump)
  FFF5CF09  FB16ED            mov.l   #-13h, r1
loc_FFF5CF0C:
  ; XREF IN: 0xFFF5CE68(Code_Near_Jump), 0xFFF5CE80(Code_Near_Jump), 0xFFF5CE93(Code_Near_Jump), 0xFFF5CE9D(Code_Near_Jump), 0xFFF5CEAD(Code_Near_Jump), 0xFFF5CEB2(Code_Near_Jump), 0xFFF5CEEB(Code_Near_Jump), 0xFFF5CEF0(Code_Near_Jump), ... (+5)
  FFF5CF0C  02                rts
