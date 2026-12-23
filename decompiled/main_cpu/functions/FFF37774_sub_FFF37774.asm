; ============================================================================
; Function: sub_FFF37774
; Address:  0xFFF37774 - 0xFFF377D9 (size=101 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A27D (sub_FFF3A24B) [Code_Near_Call]
; ============================================================================

sub_FFF37774:
  FFF37774  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3777A  5844              movu.b  [r4], r4
  FFF3777C  FB5214FEF7FF      mov.l   #unk_FFF7FE14, r5  ; XREF OUT: 0xFFF7FE14:unk_FFF7FE14
  FFF37782  751430            mul     #30h, r4 ; '0'
  FFF37785  4B45              add     r4, r5
  FFF37787  EC54              mov.l   [r5], r4
  FFF37789  7F04              jmp     r4
loc_FFF3778B:
  ; XREF IN: 0xFFF3A27D(Code_Near_Call)
  FFF3778B  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37791  5845              movu.b  [r4], r5
  FFF37793  6601              mov.l   #0, r1
  FFF37795  6115              cmp     #1, r5
  FFF37797  203F              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF37799  755511            cmp     #11h, r5
  FFF3779C  203A              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF3779E  755512            cmp     #12h, r5
  FFF377A1  2035              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377A3  75551D            cmp     #1Dh, r5
  FFF377A6  2030              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377A8  755520            cmp     #20h, r5 ; ' '
  FFF377AB  202B              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377AD  755523            cmp     #23h, r5 ; '#'
  FFF377B0  2026              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377B2  755513            cmp     #13h, r5
  FFF377B5  2021              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377B7  755514            cmp     #14h, r5
  FFF377BA  201C              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377BC  755515            cmp     #15h, r5
  FFF377BF  2017              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377C1  75551E            cmp     #1Eh, r5
  FFF377C4  2012              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377C6  75551F            cmp     #1Fh, r5
  FFF377C9  200D              beq.b   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377CB  755526            cmp     #26h, r5 ; '&'
  FFF377CE  10                beq.s   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377CF  61F5              cmp     #0Fh, r5
  FFF377D1  15                beq.s   loc_FFF377D6  ; XREF OUT: 0xFFF377D6:loc_FFF377D6
  FFF377D2  755510            cmp     #10h, r5
  FFF377D5  1B                bne.s   loc_FFF377D8  ; XREF OUT: 0xFFF377D8:loc_FFF377D8
loc_FFF377D6:
  ; XREF IN: 0xFFF37797(Code_Near_Jump), 0xFFF3779C(Code_Near_Jump), 0xFFF377A1(Code_Near_Jump), 0xFFF377A6(Code_Near_Jump), 0xFFF377AB(Code_Near_Jump), 0xFFF377B0(Code_Near_Jump), 0xFFF377B5(Code_Near_Jump), 0xFFF377BA(Code_Near_Jump), ... (+5)
  FFF377D6  6611              mov.l   #1, r1
loc_FFF377D8:
  ; XREF IN: 0xFFF377D5(Code_Near_Jump)
  FFF377D8  02                rts
