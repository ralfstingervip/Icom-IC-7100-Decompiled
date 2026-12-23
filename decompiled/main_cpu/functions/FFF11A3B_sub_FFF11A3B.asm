; ============================================================================
; Function: sub_FFF11A3B
; Address:  0xFFF11A3B - 0xFFF11A6A (size=47 bytes, chunks=1)
; Callers (26):
;   <- 0xFFF0FC1C (sub_FFF0FBFC) [Code_Near_Jump]
;   <- 0xFFF0FC66 (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF0FF2B (sub_FFF0FF15) [Code_Near_Jump]
;   <- 0xFFF0FFDA (sub_FFF0FFC5) [Code_Near_Jump]
;   <- 0xFFF10014 (sub_FFF10000) [Code_Near_Jump]
;   <- 0xFFF100D8 (sub_FFF10061) [Code_Near_Jump]
;   <- 0xFFF10170 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10190 (sub_FFF1017A) [Code_Near_Jump]
;   <- 0xFFF1025F (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF10282 (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF1031F (sub_FFF10309) [Code_Near_Jump]
;   <- 0xFFF10AB3 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10AE3 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10F55 (sub_FFF10F43) [Code_Near_Call]
;   <- 0xFFF11D60 (sub_FFF11D3E) [Code_Near_Call]
;   <- 0xFFF1CD91 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1DBA6 (sub_FFF1DA7C) [Code_Near_Call]
;   <- 0xFFF1F804 (sub_FFF1F804) [Code_Near_Call]
;   <- 0xFFF20C7D (sub_FFF20C2A) [Code_Near_Call]
;   <- 0xFFF21ACE (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF233F0 (sub_FFF233E4) [Code_Near_Call]
;   <- 0xFFF24F05 (sub_FFF24EDF) [Code_Near_Call]
;   <- 0xFFF3C186 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3C3A9 (sub_FFF3C392) [Code_Near_Jump]
;   <- 0xFFF41BE6 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF439B8 (sub_FFF4394F) [Code_Near_Call]
; ============================================================================

sub_FFF11A3B:
  ; XREF IN: 0xFFF0FC1C(Code_Near_Jump), 0xFFF0FC66(Code_Near_Call), 0xFFF0FF2B(Code_Near_Jump), 0xFFF0FFDA(Code_Near_Jump), 0xFFF10014(Code_Near_Jump), 0xFFF100D8(Code_Near_Jump), 0xFFF10170(Code_Near_Call), 0xFFF10190(Code_Near_Jump), ... (+18)
  FFF11A3B  FB32362C0000      mov.l   #byte_2C36, r3  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11A41  B0B5              movu.b  2[r3], r5
  FFF11A43  6105              cmp     #0, r5
  FFF11A45  11                beq.s   loc_FFF11A4E  ; XREF OUT: 0xFFF11A4E:loc_FFF11A4E
  FFF11A46  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF11A4C  F054              bset    #4, [r5].b
loc_FFF11A4E:
  ; XREF IN: 0xFFF11A45(Code_Near_Jump)
  FFF11A4E  6605              mov.l   #0, r5
  FFF11A50  C335              mov.b   r5, [r3]
  FFF11A52  80B5              mov.b   r5, 2[r3]
  FFF11A54  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11A5A  F15F06            bclr    #7, 6[r5].b
  FFF11A5D  F15C2C            bclr    #4, 2Ch[r5].b
  FFF11A60  F15E89            bclr    #6, 89h[r5].b
  FFF11A63  F15F50            bclr    #7, 50h[r5].b
  FFF11A66  3C3800            mov.b   #0, 8[r3]
  FFF11A69  02                rts
